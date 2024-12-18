From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Wed, 18 Dec 2024 04:58:14 +0000
Message-ID: <271461.c2550340176@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-2550340176
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is worth noting that IME works with `NIXOS_OZONE_WL` on, though running `code` from terminal still gives
```
➜  ~ code                                             
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-wayland-ime' is not in the list of known options, but still passed to Electron/Chromium.
```
