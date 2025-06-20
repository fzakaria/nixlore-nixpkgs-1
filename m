From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floorp: floorp sometimes crashes when navigating youtube
Date: Fri, 20 Jun 2025 16:16:08 +0000
Message-ID: <418473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418473
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Some times when i am navigating youtube floorp freezes for a seconds and then crashes.

### Steps to reproduce

add floorp to system pacakges
install ublock, sponsor block, and return youtube dislike
go to youtube.com and try to load some videos
after a few videos floorp should crash

### Expected behaviour

it shouldent crash

### Screenshots

_No response_

### Relevant log output

```console
console.warn: "CSK Init Completed"
console.error: ({})
console.log: ({initialized:true})
console.log: false
console.log: "blob:null/50da17e5-8856-431e-856d-a254a837d947"
console.log: "blob:null/8fbfd5a2-12c9-4f10-8c84-cee9f53eb03d"
console.log: "blob:null/70ce0c04-7d0d-4497-bf63-2b1dace8dc41"
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval, line 1840: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval line 1 > eval, line 1: unreachable code after return statement
JavaScript warning: https://www.google.com/js/th/V4eaB1J7ctq34KV2kHUEz8iezleqI1mOETyj9CAFCW0.js line 2 > eval line 1840 > eval line 1 > eval line 1 > eval, line 1: unreachable code after return statement
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.warn: "This Event is registered in System: [object KeyboardEvent]"
console.error: (new TypeError("linkMap is undefined", "resource://gre/modules/NewTabUtils.sys.mjs", 2003))
Exiting due to channel error.
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=22.55) Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=23.3745) Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: CompositorBridgeChild receives IPC close with reason=AbnormalShutdown (t=23.6312) zsh: segmentation fault (core dumped)  floorp
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250620.c0b96fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/486ggzqy9c9qh78bxjrphzykl98a0ccg-source`

### Notify maintainers

@christoph-heiss
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418473
