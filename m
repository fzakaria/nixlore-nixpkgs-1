From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Tue, 12 Dec 2023 00:19:54 +0000
Message-ID: <273555.rc1423262289@nixpkgs.nixlore.dev>
In-Reply-To: <273555.patch.b9ea164053ef@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.patch.b9ea164053ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1423262289
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/generic.nix b/pkgs/applications/graphics/freecad/generic.nix
> @@ -0,0 +1,175 @@
> +{ python3Packages, pname, version, owner, rev, hash, patches }:

just passing a `src` instead of `pname, version, owner, rev, hash` could be more ergonomic
and remove python3Packages
