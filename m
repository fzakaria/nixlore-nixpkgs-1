From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Mon, 31 Mar 2025 09:34:11 +0000
Message-ID: <389363.c2765686716@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2765686716
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see: parcel has a watcher under `packages/amplify/node_modules/@parcel/watcher/prebuilds/`... for all platforms, even windows, *except* aaarch64...:

```
darwin-arm64  darwin-x64  linux-x64  win32-x64
```
