From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake117x: init 1.17
Date: Sun, 25 Aug 2024 17:04:24 +0000
Message-ID: <329245.rc1730396641@nixpkgs.nixlore.dev>
In-Reply-To: <329245.rc1726737316@nixpkgs.nixlore.dev>
References: <329245@nixpkgs.nixlore.dev> <329245.rc1726737316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329245#discussion_r1730396641
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.17.x.nix b/pkgs/development/tools/misc/automake/automake-1.17.x.nix

I don't know of an established pattern here but I think you could implement the generic.nix pattern as usual (inherit from the callPackage in all-packages) but simply use the by-name path.
