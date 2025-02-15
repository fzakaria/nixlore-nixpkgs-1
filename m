From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_lunatask_2.0.13_=E2=86=92_2.0.16?=
Date: Sat, 15 Feb 2025 12:55:11 +0000
Message-ID: <382300.c2660913677@nixpkgs.nixlore.dev>
In-Reply-To: <382300@nixpkgs.nixlore.dev>
References: <382300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382300#issuecomment-2660913677
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already tried it myself. The download link changed, it now directly downloads from GitHub.

The new URL can just be changed to this:
```nix
url = "https://github.com/lunatask/lunatask/releases/download/v${version}/Lunatask-${version}.AppImage";
```

I was able to build it, but the current launch flags seem not to work. Removing them seems to do the trick, but I would consider that a workaround.
