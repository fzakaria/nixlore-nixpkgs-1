From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Thu, 16 Jan 2025 17:13:41 +0000
Message-ID: <369375.rc1918918114@nixpkgs.nixlore.dev>
In-Reply-To: <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1918918114
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> +  version = "0.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "mchehab";
>      repo = "rasdaemon";
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    rev = "refs/tags/v${finalAttrs.version}";

`tag = "v${finalAttrs.version}"`
