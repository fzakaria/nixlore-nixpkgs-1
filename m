From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.3.0 -> 4.4.0
Date: Fri, 15 Dec 2023 20:11:04 +0000
Message-ID: <274496.rc1428437259@nixpkgs.nixlore.dev>
In-Reply-To: <274496.patch.9e1d149f0582@nixpkgs.nixlore.dev>
References: <274496@nixpkgs.nixlore.dev> <274496.patch.9e1d149f0582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274496#discussion_r1428437259
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/dafny/default.nix b/pkgs/applications/science/logic/dafny/default.nix
> @@ -8,19 +8,17 @@
> [...]
> -    hash = "sha256-bnKaaqh1/921SRwnwqgYb31SJ8vguEBtzywPTz79S6I=";
> +    hash = "sha256-rnPZms60vRtefEV+3IeVXoZJU9WMjVxPVioRaEcyw/o=";
>    };
>  
>    postPatch =
> -    # This version number seems to be hardcoded and didn't get updated with the
> -    # version bump from 4.2.0 to 4.3.0.
> -    let dafnyRuntimeJarVersion = "4.2.0";

nit: would you mind deleting this entirely and replacing the single use of dafnyRuntimeJarVersion by ${version} ?
