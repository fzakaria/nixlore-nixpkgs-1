From: "BaconCondensate" <BaconCondensate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: filen-desktop: Mount as network drive fails
Date: Sat, 30 Aug 2025 07:13:21 +0000
Message-ID: <412631.c3239021523@nixpkgs.nixlore.dev>
In-Reply-To: <412631@nixpkgs.nixlore.dev>
References: <412631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412631#issuecomment-3239021523
X-GitHub-Login: BaconCondensate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still an issue for me, even after updating to the latest version (non-appimage)

https://github.com/user-attachments/assets/ffcd4273-b86e-434a-9d56-901473133d2f

https://github.com/user-attachments/assets/4ef10185-8563-456d-90d2-d08bbbd8fb23
```
Error occurred in handler for 'restartNetworkDrive': Error: Could not start network drive (exit).
    at ChildProcess.<anonymous> (/nix/store/i6l5yz6ia1rd6nvwq6j12bwzmf6pjvm7-filen-desktop-3.0.47-extracted/resources/app.asar/node_modules/@filen/network-drive/dist/index.js:728:24)
    at ChildProcess.emit (node:events:518:28)
    at ChildProcess._handle.onexit (node:internal/child_process:293:12)

```
