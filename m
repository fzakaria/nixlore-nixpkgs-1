From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Mon, 04 Dec 2023 21:17:15 +0000
Message-ID: <271427.rc1414510648@nixpkgs.nixlore.dev>
In-Reply-To: <271427.rc1413220567@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.rc1413220567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1414510648
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librenms-agent/package.nix b/pkgs/by-name/li/librenms-agent/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.2.6b5";
> +
> +  src = fetchFromGitHub {
> +    owner = "librenms";
> +    repo = "librenms-agent";
> +    # upstream provides no git tags
> +    rev = "f6d6ff5b88bd47e738754fe72c4a4e5eb4e78d08";
> +    sha256 = "sha256-b62xkwJ09BQe/XRXZqnOr5JUpLjLIqYRETr/wTim/h4=";

@AndersonTorres , done. Please re-review.
