From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.39 -> 1.2.43
Date: Mon, 12 Aug 2024 18:30:51 +0000
Message-ID: <334162.rc1714213021@nixpkgs.nixlore.dev>
In-Reply-To: <334162.patch.96f040ea07be@nixpkgs.nixlore.dev>
References: <334162@nixpkgs.nixlore.dev> <334162.patch.96f040ea07be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334162#discussion_r1714213021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -1,17 +1,25 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-K1FGiUNXSyCTmF//dculpnkTyn3hfqWrOiMUGk9kHrA=";
> +    hash = "sha256-1/go7mL2uRzzV/iiTXsgZHGNW8EIONwEnb4jcMiKkv4=";
>    };
>    vendorHash = null;
>  
> +  patches = [
> +    # https://github.com/openshift/rosa/pull/2326/

Can you please add a comment mentioning that it should be removed at the next bump ?
