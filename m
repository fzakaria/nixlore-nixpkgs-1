From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Tue, 19 Dec 2023 20:35:41 +0000
Message-ID: <269055.rc1431914507@nixpkgs.nixlore.dev>
In-Reply-To: <269055.rc1411165321@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev> <269055.rc1411165321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#discussion_r1431914507
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  pname = "overskride";
> +  version = "0.5.6";
> +  owner = "kaii-lb";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = pname;

Not sure why `finalAttrs` didn't occur to me :smile:
