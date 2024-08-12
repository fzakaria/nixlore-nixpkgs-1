From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosa: 1.2.39 -> 1.2.43
Date: Mon, 12 Aug 2024 18:26:44 +0000
Message-ID: <334162.rc1714208591@nixpkgs.nixlore.dev>
In-Reply-To: <334162.rc1714184918@nixpkgs.nixlore.dev>
References: <334162@nixpkgs.nixlore.dev> <334162.rc1714184918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334162#discussion_r1714208591
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosa/package.nix b/pkgs/by-name/ro/rosa/package.nix
> @@ -2,16 +2,21 @@
> [...]
> -    hash = "sha256-K1FGiUNXSyCTmF//dculpnkTyn3hfqWrOiMUGk9kHrA=";
> +    hash = "sha256-1/go7mL2uRzzV/iiTXsgZHGNW8EIONwEnb4jcMiKkv4=";
>    };
>    vendorHash = null;
>  
> +  patches = [
> +    # https://github.com/openshift/rosa/pull/2326/
> +    ./rosa-pr-2326.patch

I have removed the patch file and used fetchpatch as per your suggestion. I've force pushed the changes into the previous commit

I was also waiting for this PR to pass before I let you know in the other PR. You were faster :)

Thanks a ton for your patience and your help!
