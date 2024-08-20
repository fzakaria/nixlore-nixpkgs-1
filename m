From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goutline: init at 1.0.1
Date: Tue, 20 Aug 2024 15:00:25 +0000
Message-ID: <334258.rc1723475331@nixpkgs.nixlore.dev>
In-Reply-To: <334258.rc1722614990@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev> <334258.rc1722614990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258#discussion_r1723475331
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goutline/package.nix b/pkgs/by-name/go/goutline/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "goutline";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "1pkg";
> +    repo = pname;

Makes sense; I've changed it, thank you.
