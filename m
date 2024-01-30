From: "0nyr" <0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfannots2json: init at 1.0.16
Date: Tue, 30 Jan 2024 07:58:46 +0000
Message-ID: <284847.rc1470730132@nixpkgs.nixlore.dev>
In-Reply-To: <284847.rc1470414386@nixpkgs.nixlore.dev>
References: <284847@nixpkgs.nixlore.dev> <284847.rc1470414386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284847#discussion_r1470730132
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "pdfannots2json";
> +  version = "1.0.16";
> +
> +  src = fetchFromGitHub {
> +    owner = "mgmeyers";
> +    repo = pname;

Ok, thanks.
