From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2024.1_5118 -> 2024.4_5253
Date: Mon, 28 Apr 2025 14:01:44 +0000
Message-ID: <397100.rc2063730284@nixpkgs.nixlore.dev>
In-Reply-To: <397100.rc2061625189@nixpkgs.nixlore.dev>
References: <397100@nixpkgs.nixlore.dev> <397100.rc2061625189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397100#discussion_r2063730284
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -15,11 +15,11 @@ let
> [...]
>    pname = "moneydance";
> -  version = "2024.1_5118";
> +  version = "2024.4_5253";
>  
>    src = fetchzip {
> -    url = "https://infinitekind.com/stabledl/2024_5118/moneydance-linux.tar.gz";
> -    hash = "sha256-wwSb3CuhuXB4I9jq+TpLPbd1k9UzqQbAaZkGKgi+nns=";
> +    url = "https://infinitekind.com/stabledl/2024.4.5253/moneydance-linux.tar.gz";

Done, thanks. FWIW the reason it was this way before is that upstream has been quite inconsistent on the way it's named these things for different versions, but I support this effort at speaking this little bit of change into the universe.
