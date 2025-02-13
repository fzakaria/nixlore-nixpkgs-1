From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naps2: 7.4.3 -> 7.5.3 and use non-EOL dotnet
Date: Thu, 13 Feb 2025 17:23:16 +0000
Message-ID: <378332.rc1954923411@nixpkgs.nixlore.dev>
In-Reply-To: <378332.rc1953650751@nixpkgs.nixlore.dev>
References: <378332@nixpkgs.nixlore.dev> <378332.rc1953650751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378332#discussion_r1954923411
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
> @@ -1,23 +1,24 @@
> [...]
> -  version = "7.4.3";
> +  version = "7.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "cyanfish";
>      repo = "naps2";
> -    rev = "v${version}";
> +    tag = "v${finalAttrs.version}";

Yes
