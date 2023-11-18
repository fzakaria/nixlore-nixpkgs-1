From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sat, 18 Nov 2023 12:38:44 +0000
Message-ID: <268299.rc1398202210@nixpkgs.nixlore.dev>
In-Reply-To: <268299.patch.45e93e8db0da@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.patch.45e93e8db0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1398202210
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

There is bunch of formatting changes. There is surprisingly few, so the file is formatted using `nix-fmt` (what I use), but someone added few extra spaces in few spots.

I think it's good to format it since it affects just a few lines (and that top comment).
