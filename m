From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 02:39:47 +0000
Message-ID: <332505.rc1708465107@nixpkgs.nixlore.dev>
In-Reply-To: <332505.rc1708282845@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.rc1708282845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708465107
X-GitHub-Login: Builditluc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "34";
> +  commit = "38dc748";
> +
> +  src = fetchFromGitHub {
> +    owner = "codecrafters-io";
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-rNWGd+yUDIrL2P+1XEce+HH8KDfThrTPXW+EOrV/n3o=";

Ooh thanks, didn't know this was a thing / didn't think about it!
