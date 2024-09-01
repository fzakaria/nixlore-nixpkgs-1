From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Sun, 01 Sep 2024 13:44:06 +0000
Message-ID: <338794.rc1740108338@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1740108338
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +  v8,
> +  # cheating a bit ;)
> +  onlyoffice-documentserver
> +}:
> +
> +let
> +  # see core/Common/3dParty/fetch.sh
> +  katana-parser-src = fetchFromGitHub {

maybe we should make those more overridable?
