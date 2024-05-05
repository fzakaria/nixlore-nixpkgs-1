From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Sun, 05 May 2024 13:06:08 +0000
Message-ID: <309073.rc1590310693@nixpkgs.nixlore.dev>
In-Reply-To: <309073.rc1590305515@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.rc1590305515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1590310693
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-WHxpx20O/HuCWqbY4zTxcjyIhW3+FQtTz5sUGAda71g=";
> +  };
> +
> +  vendorHash = "sha256-dswNJQWqN+u/mnpbj9se2j9uEi0ewNTXVlN3WnNbcyg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {

Should I remove the `with` in `maintainers = with lib.maintainers` too? As in write `lib.maintainers` for each maintainer?
