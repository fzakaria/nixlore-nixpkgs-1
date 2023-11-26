From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rl-23.11: New outline proposal
Date: Sun, 26 Nov 2023 20:56:46 +0000
Message-ID: <270257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270257
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the outline of previous release notes looks like:
```
- Highlights
- New services
- Backwards incompatibilities
- Other notable changes
- Nixpkgs internals
```

For 23.11, proposed outline:
```
- Intro
- NIXOS
    + breaking changes
        * A
        * B
        * ...
    + new services 
- NIXPKGS
    + lib
    + internals
- RELEASE TOC
```

## Rationale
 All entries can be split into:
  - **breaking changes**: those that require the user to take action or change default value.
  - **new services**: the user might be interested in using some new functionality.
  - **internals**: non visible changes, possibly refactors that at least aim to maintain compatibility.
 
 The previous **highlights** and **other notable changes** are redundant sections. Check [this commit](https://github.com/alejandrosame/nixpkgs/commit/1cd8ded2785db3f27cb4e2c810ec6b65c61c97e7) to see how the **highlights** entries can be moved to either **backwards incompatibilities** or **new services** section.

 With the introduction of nixpkgs lib release notes with [PR 268871](https://github.com/NixOS/nixpkgs/pull/268871), the nixpkgs section of the release notes deserves being highlighted on its own.

 The table of contents (TOC) should go last to prevent breaking the normal reading flow. At least breaking changes should have headings referencing the software they involve, so it appears in the TOC for quick scanning.

 The intro to the release notes will be prose where the release will be hyped up, and readers will be redirected to the TOC if they wish to quickly scan what's relevant for them.

@riotbib @figsoda @RaitoBezarius @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270257
