From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Fri, 26 Apr 2024 03:29:21 +0000
Message-ID: <304943.rc1580438990@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1580061309@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1580061309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580438990
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "todds-encoder";
> +    repo = "todds";
> +    rev = version;
> +    hash = "sha256-nyYFYym9ZZskkaTPV30+QavdqpvVopnIXXZC6zkeu7c=";
> +    fetchSubmodules = true;

turns out it wasn't needed at all :p didn't think to check if the submodule was actually necessary for the  build
