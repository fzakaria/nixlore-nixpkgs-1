From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4est: 0-unstable-2021-06-22 -> 2.8.7
Date: Wed, 23 Jul 2025 23:36:47 +0000
Message-ID: <415439.rc2226954772@nixpkgs.nixlore.dev>
In-Reply-To: <415439.patch.556cd7c66d2b@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev> <415439.patch.556cd7c66d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439#discussion_r2226954772
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/p4/p4est/package.nix b/pkgs/by-name/p4/p4est/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  pname = "p4est";
> +  version = "2.8.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "cburstedde";
> +    repo = "p4est";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-8JvKaYOP4IO1Xmim74KNHvMLOV3y9VRoT76RBCaRyhI=";

`hash =`
