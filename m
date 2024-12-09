From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeplane: 1.11.14 -> 1.12.8, use Gradle 8
Date: Mon, 09 Dec 2024 17:52:22 +0000
Message-ID: <358907.rc1876436440@nixpkgs.nixlore.dev>
In-Reply-To: <358907.patch.033d2e3a6a0a@nixpkgs.nixlore.dev>
References: <358907@nixpkgs.nixlore.dev> <358907.patch.033d2e3a6a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358907#discussion_r1876436440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
> @@ -5,22 +5,23 @@
> [...]
> +  gradle = gradle_8;
>  
>    src = fetchFromGitHub {
>      owner = "freeplane";
>      repo = "freeplane";
> -    rev = "release-${version}";
> -    hash = "sha256-zEQjB57iiKVQnH8VtynpEGKNAa2e+WpqnGt6fnv5Rjs=";
> +    # 1.12.7 was not tagged

1.12.8 was https://github.com/freeplane/freeplane/releases/tag/release-1.12.8 lets use that
