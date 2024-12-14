From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maildir-rank-addr: init at 1.4.1
Date: Sat, 14 Dec 2024 20:19:03 +0000
Message-ID: <364888.rc1885377361@nixpkgs.nixlore.dev>
In-Reply-To: <364888.rc1884659038@nixpkgs.nixlore.dev>
References: <364888@nixpkgs.nixlore.dev> <364888.rc1884659038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364888#discussion_r1885377361
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maildir-rank-addr/package.nix b/pkgs/by-name/ma/maildir-rank-addr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildGoModule rec {
> +  pname = "maildir-rank-addr";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferdinandyb";
> +    repo = "maildir-rank-addr";
> +    rev = "v${version}";

Thanks, I didn't know about `tag` yet!
