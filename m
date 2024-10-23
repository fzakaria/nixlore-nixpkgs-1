From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy-ng: init at 0.40
Date: Wed, 23 Oct 2024 15:10:43 +0000
Message-ID: <318263.rc1813006435@nixpkgs.nixlore.dev>
In-Reply-To: <318263.rc1809046164@nixpkgs.nixlore.dev>
References: <318263@nixpkgs.nixlore.dev> <318263.rc1809046164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318263#discussion_r1813006435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomboy-ng/package.nix b/pkgs/by-name/to/tomboy-ng/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tomboy-notes";
> +    repo = "tomboy-ng";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-2zU61/ulFJa1337SqbUQFi/Hv5s+wM3h3t/nIR/3XvM=";
> +  };
> +  kcontrols = fetchFromGitHub {

true
