From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 20:04:02 +0000
Message-ID: <304943.rc1580061309@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.ba9f1baf6d6f@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.ba9f1baf6d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580061309
X-GitHub-Login: SuperSandro2000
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

Can we use the vcpkg from nixpkgs instead?
