From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vscode_1.99.3_=E2=86=92_1.100?=
Date: Fri, 09 May 2025 10:55:43 +0000
Message-ID: <405528.c2866110291@nixpkgs.nixlore.dev>
In-Reply-To: <405528@nixpkgs.nixlore.dev>
References: <405528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405528#issuecomment-2866110291
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a simple bump of version+hash, the installation and update of extensions seems to be broken (partially). This is likely due to the mandatory extension signature verification introduced in https://code.visualstudio.com/updates/v1_100#_mandatory-extension-signature-verification.

```log
2025-05-09 12:49:57.155 [info] [Shared] Extension signature verification result for ms-toolsai.jupyter: UnknownError. Internal Code: 159. Executed: true. Duration: 7ms.
2025-05-09 12:49:57.156 [error] [Shared] Error while installing the extension ms-toolsai.jupyter Signature verification failed with 'UnknownError' error. vscode-userdata:/home/user/.vscode/extensions/extensions.json
2025-05-09 12:49:57.156 [error] [Shared] [uncaught exception in sharedProcess]: Signature verification failed with 'UnknownError' error.: SignatureVerificationInternal: Signature verification failed with 'UnknownError' error.
    at yh.xb (file:///nix/store/22kq4qmy791zha41rh9npaz3w33xf6l0-vscode-1.100.0/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:64415)
    at async yh.wb (file:///nix/store/22kq4qmy791zha41rh9npaz3w33xf6l0-vscode-1.100.0/lib/vscode/resources/app/out/vs/code/electron-utility/sharedProcess/sharedProcessMain.js:74:62886)
```
