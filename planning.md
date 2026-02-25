# Local Impact — Studio Planning

**PR #1** | Branch: `studio/local-impact` → `main` | Repo: `johnenthonyevans/local-impact`


## Instructions

You are setting up a new project from a studio planning PR. **Go ahead and build it end-to-end — do not stop to ask the user for permission.** The goal is a working prototype the user can see and interact with.

1. **Gather context.** Read README.md, .drift/studio.json, and .drift/prs/1/prompt.md for the full brief.
2. **If there are Figma links above**, fetch the design using the `figma-desktop` MCP `get_design_context` tool. If the design is too large, use `get_screenshot` to get the visual. Analyze layout, components, colors, and typography.
3. **Determine the platform.** Based on the design and description, decide if this is:
   - **Web** — Use the `/vercel` skill to scaffold a Next.js app, deploy to Vercel, and get a live URL the user can visit.
   - **Mobile (iOS)** — Set up an Xcode project with SwiftUI, build and run in the simulator so the user can see it.
4. **Plan the implementation.** Think through architecture (framework, file structure, components), then proceed immediately to building.
5. **Scaffold and build.** Set up the project, install dependencies, implement all components based on the design.
6. **Get it running.**
   - Web: Deploy via `/vercel` or run `npm run dev` for local preview. Always get a live URL.
   - iOS: Build with `xcodebuild` and open in Simulator.
7. **Commit your work.** Stage and commit the implementation to the branch.

## Current Plan

**PR #1** (`studio/local-impact` → `main`)

New PR — will implement the initial work described in the PR description.


## Execution Prompt

# Execution Prompt: Local Impact — Studio Planning

## Task

You are implementing PR #1 on johnenthonyevans/local-impact. Branch: `studio/local-impact`. State: new.

## PR Description

I’d love a prototype of the screens, something to simply click through and share with others.

## Instructions

1. If the PR description references images, read the image files for visual context before implementing.
2. Review the PR description and implement the initial work.
3. When done, run:
   ```
   /Users/john/Code/Drift/agent/drift-agent update --repo johnenthonyevans/local-impact --pr 1 --repo-dir . --message "summary of what you implemented"
   ```

## Guard Rails

- Do NOT merge the PR.
- Do NOT create new branches.
- Do NOT modify the .drift/ directory.
- Do NOT run drift-agent commands other than `update`.
- Focus on implementing the plan, then call update. That's it.
