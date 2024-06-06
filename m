From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] leftwm-theme: init at 0.1.2, leftwm-config: init at a9f2f21ece3a01d6c36610295ae3163644d3f99e
Date: Thu, 06 Jun 2024 16:07:58 +0000
Message-ID: <317279.rc1629815351@nixpkgs.nixlore.dev>
In-Reply-To: <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev> <317279.patch.6b79d3caad26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279#discussion_r1629815351
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-theme/package.nix b/pkgs/by-name/le/leftwm-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "leftwm-theme";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "leftwm";
> +    repo = pname;
> +    rev = "v" + version;
> +    sha256 = "sha256-JCNpgdV4v0DzRmELAv+UwPAZ7O2V0KI4t8zirhhQshA";

use `hash`
