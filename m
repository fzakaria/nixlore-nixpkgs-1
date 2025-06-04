From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode.fhs: Transparent window
Date: Wed, 04 Jun 2025 18:47:39 +0000
Message-ID: <414012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414012
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I cannot see the VS Code window, but it has been initiated.
```
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-wayland-ime' is not in the list of known options, but still passed to Electron/Chromium.
[101932:0604/194309.340246:WARNING:wayland_object.cc(179)] Binding to wl_shm version 1 but version 2 is available.
[101932:0604/194309.340275:WARNING:wayland_object.cc(179)] Binding to gtk_shell1 version 4 but version 6 is available.
[101932:0604/194309.340284:WARNING:wayland_object.cc(179)] Binding to zwp_pointer_gestures_v1 version 1 but version 3 is available.
[101932:0604/194309.340298:WARNING:wayland_object.cc(179)] Binding to zwp_linux_dmabuf_v1 version 3 but version 5 is available.
[101932:0604/194309.340316:WARNING:wayland_object.cc(179)] Binding to wp_cursor_shape_manager_v1 version 1 but version 2 is available.
[101932:0604/194309.340366:WARNING:wayland_drm.cc(112)] Drm prime capability is not supported
[main 2025-06-04T18:43:09.434Z] [File Watcher (node.js)] Request to start watching: /home/sincorchetes/.config/Code/User (excludes: <none>, includes: <all>, filter: <none>, correlationId: <none>),/home/sincorchetes/.config/Code/User/settings.json (excludes: <none>, includes: <all>, filter: <none>, correlationId: <none>)
[main 2025-06-04T18:43:09.435Z] [File Watcher (node.js)] ignoring a path for watching who's stat info failed to resolve: /home/sincorchetes/.config/Code/User/settings.json (error: Error: ENOENT: no such file or directory, stat '/home/sincorchetes/.config/Code/User/settings.json')
[main 2025-06-04T18:43:09.435Z] [File Watcher (node.js)] starting fs.watchFile() on /home/sincorchetes/.config/Code/User/settings.json (correlationId: undefined)
[main 2025-06-04T18:43:09.438Z] Sending env to running instance...
[main 2025-06-04T18:43:09.438Z] [File Watcher (node.js)] Started watching: '/home/sincorchetes/.config/Code/User'
[main 2025-06-04T18:43:09.454Z] Sent env to running instance. Terminating...
[main 2025-06-04T18:43:09.454Z] Lifecycle#kill()
[main 2025-06-04T18:43:09.454Z] Lifecycle#onWillShutdown.fire()
```
### Steps to reproduce

Open vscode.fhs
You cannot see the window...

### Expected behaviour

Shows the VS Code Window...

### Screenshots

![Image](https://github.com/user-attachments/assets/4affeea0-d579-4756-8b5a-91d6cfa1c411)

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9, NixOS, 25.05 (Warbler), 25.05.20250602.10d7f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source`
```
### Notify maintainers

@eadwu @Synthetica9 @bobby285271 @johnrtitor @JeffLabonte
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
GitHub: https://github.com/NixOS/nixpkgs/issues/414012
