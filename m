From: "PierreBorine" <PierreBorine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 30 May 2025 16:14:31 +0000
Message-ID: <265771.c2922810665@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2922810665
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same result running `nix run github:nixos/nixpkgs/pull/265771/head#dorion`
Adding `GDK_BACKEND=x11` also only got me an empty window.
Adding `WEBKIT_DISABLE_DMABUF_RENDERER=1` as suggested [here](https://github.com/tauri-apps/tauri/issues/10702#issuecomment-2327642878) seems to be a working workaround.
I got the app to run and as far as I see, there seems to be no issues. (blur is intentional)
![30-05-2025_18:11:22-edited](https://github.com/user-attachments/assets/15f28a47-d2ad-47bb-ba88-cec4984e6bdb)
