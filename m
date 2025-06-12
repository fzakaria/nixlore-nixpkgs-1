From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Thu, 12 Jun 2025 17:21:57 +0000
Message-ID: <413330.rc2143267939@nixpkgs.nixlore.dev>
In-Reply-To: <413330.rc2142096644@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.rc2142096644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2143267939
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +}:
> +
> +let
> +  pname = "fmodstudio";
> +  version = "2.03.08";
> +  hash = "sha256-FSz4y+MevllXKyNeyoABLtcLzyePSTBNWOLB53TFyzg=";
> +
> +  fetchFmodWithLogin =

In my opinion, it looks very similar to [pianoteq package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/pianoteq/default.nix), And can be very handy for end users.
However, if it's contrary to any nixpkgs guidelines, I can stick to only the simple require file.
