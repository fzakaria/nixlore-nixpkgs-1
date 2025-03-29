From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siesta: 4.1.5 -> 5.2.2
Date: Sat, 29 Mar 2025 15:41:00 +0000
Message-ID: <385943.rc2019832491@nixpkgs.nixlore.dev>
In-Reply-To: <385943.patch.8b661bb892f8@nixpkgs.nixlore.dev>
References: <385943@nixpkgs.nixlore.dev> <385943.patch.8b661bb892f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385943#discussion_r2019832491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
> @@ -8,48 +8,56 @@
> [...]
> +  version = "5.2.2";
>  
>    src = fetchFromGitLab {
>      owner = "siesta-project";
>      repo = "siesta";
> -    rev = "v${version}";
> -    sha256 = "0lz8rfl5xwdj17zn7a30ipi7cgjwqki21a7wg9rdg7iwx27bpnmg";
> +    tag = finalAttrs.version;

No "v" prefix any more ?
