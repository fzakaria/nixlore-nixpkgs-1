From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darktable: missing map view
Date: Mon, 28 Apr 2025 13:35:31 +0000
Message-ID: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

darktable 5.0.1 is missing the map view. I could open it previosly.

Opened https://github.com/darktable-org/darktable/issues/18739 and was asked to open an issue here as it seems to be a NixOS issue.




### Steps to reproduce

1. Open Darktable.
2. Try to open the Map view, it is not there. Keyboard shortcut `m` also doesn't work.

### Expected behaviour

The map view should exist.

### Screenshots

![Image](https://github.com/user-attachments/assets/dd25f35b-88af-4aae-8986-870b4b173631)

### Relevant log output

```console
$ darktable --disable-opencl
     0.0012 [dt starting]
 darktable --disable-opencl
     4,0189 [dt_action_locate] action 'map_settings' doesn't exist
     4,0189 [dt_shortcuts_load] action path 'lib/map_settings/thumbnail display' not found
     4,0189 [dt_action_locate] action 'map_settings' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'lib/map_settings/filtered images' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/redo' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/undo' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll left' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll left wide' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll up' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll up wide' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll right' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll right wide' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll down' not found
     4,0190 [dt_action_locate] action 'map' doesn't exist
     4,0190 [dt_shortcuts_load] action path 'views/map/scroll down wide' not found
```

### Additional context

_No response_

### System metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250421.c11863f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/kcmmd6alr3lx56vkf72503h3pxgf6iv4-source`
```

### Notify maintainers

@flosse 
@mrVanDalo 
@paperdigits 
@freyacodes 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402543
