From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Mon, 16 Oct 2023 01:03:03 +0000
Message-ID: <261285.c1763573197@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1763573197
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's lots of unbundling possibilities in https://source.chromium.org/chromium/chromium/src/+/main:build/linux/unbundle/

These could automatically be removed from the archive 
https://github.com/NixOS/nixpkgs/blob/21f56f3209c0272852be7a704d9b21f2601c72e3/pkgs/applications/networking/browsers/chromium/common.nix#L96-L107
with a comment to remember to update the hash when a lib is added there
