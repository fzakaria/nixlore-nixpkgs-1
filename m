From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tslib: init at 1.23
Date: Tue, 01 Oct 2024 06:50:31 +0000
Message-ID: <345302.rc1782207100@nixpkgs.nixlore.dev>
In-Reply-To: <345302.rc1780303045@nixpkgs.nixlore.dev>
References: <345302@nixpkgs.nixlore.dev> <345302.rc1780303045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345302#discussion_r1782207100
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "1.23";
> +
> +  src = fetchFromGitHub {
> +    owner = "libts";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
> +  };

Ah okay, I see your point.
