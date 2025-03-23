From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.22.1 -> 0.25.0
Date: Sun, 23 Mar 2025 19:20:27 +0000
Message-ID: <392288.rc2009204970@nixpkgs.nixlore.dev>
In-Reply-To: <392288.patch.00a3a62a70f6@nixpkgs.nixlore.dev>
References: <392288@nixpkgs.nixlore.dev> <392288.patch.00a3a62a70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392288#discussion_r2009204970
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -8,12 +8,12 @@
> [...]
> +  version = "0.24.7";
>  
>    src = fetchFromGitHub {
>      owner = "simulot";
>      repo = "immich-go";
> -    rev = "${version}";
> +    rev = "v${version}";
>      hash = "sha256-6bLjHKkEghbY+UQFrgbfeHwOjtks1HjXbDXEr7DuJbU=";

This hash should change.
