From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gssg: init at 0-unstable-2024-11-23
Date: Sun, 24 Nov 2024 02:11:00 +0000
Message-ID: <358312.rc1855329129@nixpkgs.nixlore.dev>
In-Reply-To: <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev> <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312#discussion_r1855329129
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildGoModule,
> +}:
> +
> +buildGoModule {
> +  pname = "gssg";
> +  version = "0-unstable-2024-11-23";
> +
> +  src = fetchFromGitea {

I'm still new to building nix packages, but wouldn't `fetchFromSourcehut` be better?

Example: https://git.sr.ht/~vendion/vendionOS/tree/master/item/pkgs/gssg/default.nix
