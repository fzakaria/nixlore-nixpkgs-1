From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Tue, 06 Aug 2024 07:44:15 +0000
Message-ID: <332505.rc1705066112@nixpkgs.nixlore.dev>
In-Reply-To: <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1705066112
X-GitHub-Login: afh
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
> +    sha256 = "sha256-rNWGd+yUDIrL2P+1XEce+HH8KDfThrTPXW+EOrV/n3o=";

`hash` is preferred over `sha256` as it provides more flexibility to change the hashing algorithm in the future
```suggestion
    hash = "sha256-rNWGd+yUDIrL2P+1XEce+HH8KDfThrTPXW+EOrV/n3o=";
```
