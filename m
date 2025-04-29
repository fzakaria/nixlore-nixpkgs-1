From: "IliyanKostov9" <IliyanKostov9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: viber: Unable to use camera
Date: Tue, 29 Apr 2025 21:10:12 +0000
Message-ID: <402911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402911
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I'm unable to use the camera in video calls.
The user message is the following:

https://github.com/user-attachments/assets/00128b0e-ec63-4664-bcca-fa5d16240afb

I have both tried using viber with and without sandboxing (firejail), no luck.
The error message on firejail:

Logs
_Ignoring "dbus-user.talk org.freedesktop.Notifications" and 2 other dbus-user filter rules.
</br>
Parent pid 207418, child pid 207419
</br>
Base filesystem installed in 1.08 ms
</br>
Child process initialized in 16.31 ms
</br>
qt.qml.typeregistration: Invalid QML element name "ViberAdsItem"; value type names should begin with a lowercase letter
</br>
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "stateChanged"
</br>
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "connectivityChanged"
</br>
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "deviceTypeChanged"
</br>
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "meteredChanged"
</br>
could not load multimedia backend "ffmpeg"
</br>
QtMultimedia is not currently supported on this platform or compiler.
</br>
Failed to initialize QMediaRecorder "Not available"
</br>
Failed to initialize QMediaCaptureSession "Not available"
</br>
qml: DESIGN_SYSTEM currentTheme: Dark
</br>
qml: DPR: updating dpr 1.5
</br>
qml: CALL_WEB_VIEW_DEBUG: callWebEngineLoader active: false
</br>
qml: ADS: false activeAd 0 0 0 QSize(-1, -1) QSize(-1, -1)  0
</br>
qml: Current screen: eDP-1-0 [w=1707, h=1067, daw=1707, dah=1067, dpr=1.5]
</br>
qml: incomingCallWindow active: false
</br>
qml: DPR: setting dpr 1.5
</br>
qml: Geometry: mh=112, mw=921, h=112, w=921, sah=1067, saw=1707
</br>
qml: Position: x=393, y=905
</br>
qml: 0: qrc:///CommonWeb/vision_wasm_internal.js Ln: 4523 -> I0429 20:57:51.728000 1880752 gl_context.cc:374] GL version: 3.0 (OpenGL ES 3.0 (WebGL 2.0 (OpenGL ES 3.0 Chromium))), renderer: WebKit WebGL
</br>
qml: 1: qrc:///CommonWeb/vision_wasm_internal.js Ln: 545 -> W0429 20:57:51.729000 1880752 gl_context.cc:1060] OpenGL error checking is disabled
</br>
qml: 0: qrc:///CommonWeb/vision_wasm_internal.js Ln: 1016 -> Graph successfully started running.
</br>
qml: 0: qrc:///CommonWeb/Utils.js Ln: 46 -> 0.167 JS: !!! Init camera error: TypeError: Failed to execute 'getUserMedia' on 'MediaDevices': At least one of audio and video must be requested_

### Steps to reproduce

1.  Install viber
2. Open viber (non-sandbox)
3. Click on your profile icon
4. Click on the Settings Menu
5. Go to Call settings
6. The error message shows up

### Expected behaviour

Camera should be accessible and used by viber

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 24.11 (Vicuna), 24.11.20250427.26245db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/acmpqcz4y7dzn34qnn4h097zm97q7sm8-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402911
