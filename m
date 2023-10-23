From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Mon, 23 Oct 2023 06:41:18 +0000
Message-ID: <262669.rc1368190375@nixpkgs.nixlore.dev>
In-Reply-To: <262669.patch.9f47eed1a348@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev> <262669.patch.9f47eed1a348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#discussion_r1368190375
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/call-xorg.nix b/pkgs/servers/x11/xorg/call-xorg.nix

We need to decide on either having one big file or many small ones, because at this point it's easy to change to one big file like I had in the first commit.
