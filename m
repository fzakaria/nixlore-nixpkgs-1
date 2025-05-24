From: "Fabled-Sable-Girl" <Fabled-Sable-Girl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimevr: doesnt detect/add slimevr trackers
Date: Sat, 24 May 2025 16:30:59 +0000
Message-ID: <410578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410578
X-GitHub-Login: Fabled-Sable-Girl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

While doing setup and trying to add slimevr trackers, slimevr cannot find/detect the trackers. My computer knows something connected but slimevr cant see anything. There is a brief time where when the tracker is plugged in that it detects the tracker it does not matter if the tracker is on or not but it instantly loses connection, this pop up only happens when on the home tab of the application.

### Steps to reproduce

launch slimevr
click setup wizard
plug in tracker and turn the tracker on
fails to detect anything connected

### Expected behaviour

slimevr to detect and add/configure trackers to the software

### Screenshots

_No response_

### Relevant log output

```console
2025-05-24 10:07:58 [SEVERE] SLF4J(W): No SLF4J providers were found.
2025-05-24 10:07:58 [SEVERE] SLF4J(W): Defaulting to no-operation (NOP) logger implementation
2025-05-24 10:07:58 [SEVERE] SLF4J(W): See https://www.slf4j.org/codes.html#noProviders for further details.
2025-05-24 10:07:59 [INFO] [Keybinding] Currently only supported on Windows. Keybindings will be disabled.
2025-05-24 10:07:59 [INFO] [SolarXR Bridge] Socket /run/user/1000/SlimeVRRpc created
2025-05-24 10:07:59 [INFO] [SteamVR Feeder Bridge] Socket /run/user/1000/SlimeVRInput created
2025-05-24 10:07:59 [INFO] [SteamVR Driver Bridge] Socket /run/user/1000/SlimeVRDriver created
2025-05-24 10:07:59 [INFO] [WebSocket] Web Socket VR Bridge started on port 21110
2025-05-24 10:07:59 [INFO] [WebSocketAPI] New connection from: 0:0:0:0:0:0:0:1
2025-05-24 10:08:59 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:08:59 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:08:59 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:00 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:00 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:09:00 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:01 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:01 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:09:01 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:02 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:02 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:09:02 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:03 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:03 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:09:03 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:04 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:04 [INFO] [SerialHandler] No serial ports found to connect to (0) total ports
2025-05-24 10:09:04 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:05 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:05 [INFO] [SerialHandler] Trying to connect to new serial port USB Serial
2025-05-24 10:09:06 [WARNING] [SerialHandler] Can't open serial port USB Serial, last error: 13
2025-05-24 10:09:06 [INFO] [SerialHandler] Serial port wasn't open...
2025-05-24 10:09:06 [INFO] [SerialHandler] Trying to open: null, auto: true
2025-05-24 10:09:06 [INFO] [SerialHandler] Trying to connect to new serial port USB Serial
2025-05-24 10:09:07 [WARNING] [SerialHandler] Can't open serial port USB Serial, last error: 13
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.11 (Xantusia), 25.11pre803506.2795c506fe8f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nvw9cf1nffldxzahsbiv7jgfp832i26b-nixos/nixos`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@ImUrX 
@gale-username 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410578
