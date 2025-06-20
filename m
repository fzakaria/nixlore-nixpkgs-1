From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] completely: 0.6.3 -> 0.7.1
Date: Fri, 20 Jun 2025 00:25:52 +0000
Message-ID: <411134.rc2157817097@nixpkgs.nixlore.dev>
In-Reply-To: <411134@nixpkgs.nixlore.dev>
References: <411134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411134#discussion_r2157817097
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/completely/package.nix b/pkgs/by-name/co/completely/package.nix
> @@ -4,20 +4,20 @@
> [...]
> +bundlerApp rec {
>    pname = "completely";
>  
>    gemdir = ./.;
>    exes = [ "completely" ];
>  
> -  passthru.updateScript = bundlerUpdateScript "completely";
> +  passthru.updateScript = bundlerUpdateScript pname;

please revert this change
