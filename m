From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Wed, 27 Dec 2023 17:06:42 +0000
Message-ID: <276491.rc1437158663@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1436151627@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1436151627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1437158663
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "colstr";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitea {
> +    domain = "git.sleeping.town";
> +    owner = "wonder";
> +    repo = "colstr";
> +    rev = version;

Basically it's a best practice to avoid infinite recursion

Discussion: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
Nix Manual: https://nixos.org/manual/nix/stable/language/constructs.html
