From: "poly2it" <poly2it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: Unable to initialise group call
Date: Sat, 31 May 2025 11:22:35 +0000
Message-ID: <412646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412646
X-GitHub-Login: poly2it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Attempting to initialise a group call in Signal, nothing visibly happens. Two lines are printed in the console.

```
{"level":30,"time":"2025-05-31T11:12:14.003Z","msg":"got fast theme-setting value system"}
{"level":30,"time":"2025-05-31T11:12:14.030Z","msg":"got fast theme-setting value system"}
```

They are only printed the first time you try to start a call. Attempting to start a call with a single user prompts you to leave the call. Accepting *Leave Call* does not visibly change anything, and you are prompted the same way if you try to call a user again.

Calling a single user on a fresh application start works.

### Steps to reproduce

1. Open `signal-desktop`
2. Create a group if you have not already
3. Attempt to call the group

### Expected behaviour

A screen to confirm the group call should appear

### Screenshots

_No response_

### Relevant log output

```console
{"level":30,"time":"2025-05-31T11:17:47.736Z","msg":"onOutgoingVideoCallInConversation: about to start a video call"}
{"level":30,"time":"2025-05-31T11:17:47.736Z","msg":"onOutgoingVideoCallInConversation: call is deemed \"safe\". Starting lobby"}
{"level":30,"time":"2025-05-31T11:17:47.769Z","msg":"CallingClass.startCallingLobby(groupv2([REDACTED]aUs=))"}
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.11 (Xantusia), 25.11.20250520.2795c50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/p893dkrzm5rxvhnqh092prgi1a7dzmcy-source`

### Notify maintainers

@marcin-serwin @teutat3s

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412646
