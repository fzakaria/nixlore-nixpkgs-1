From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at unstable-2022-03-01
Date: Sun, 28 Apr 2024 16:19:52 +0000
Message-ID: <307230.rc1582230079@nixpkgs.nixlore.dev>
In-Reply-To: <307230.rc1582205507@nixpkgs.nixlore.dev>
References: <307230@nixpkgs.nixlore.dev> <307230.rc1582205507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307230#discussion_r1582230079
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
> @@ -0,0 +1,11 @@
> +{ wsjtx, fetchgit, qt5 }:
> +wsjtx.overrideAttrs (old: {

I'm using this pattern because it's a derivative work, and it's how the Godot derivations used to work, and I think it's a good pattern. It's also used for ioq3-scion. I've added the missing metadata though!
