From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/overlayfs: add a switch to disable prefixing with `/sysroot` for initrd mounts
Date: Fri, 18 Oct 2024 13:34:29 +0000
Message-ID: <340763.r2378080193@nixpkgs.nixlore.dev>
In-Reply-To: <340763@nixpkgs.nixlore.dev>
References: <340763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340763#pullrequestreview-2378080193
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be great if you could add a test case that exercises this functionality. Maybe in `tests/filesystems-overlayfs`.
