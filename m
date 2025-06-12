From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmodstudio: init at 2.03.07
Date: Thu, 12 Jun 2025 08:52:50 +0000
Message-ID: <413330.rc2142096644@nixpkgs.nixlore.dev>
In-Reply-To: <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
References: <413330@nixpkgs.nixlore.dev> <413330.patch.8849368e68dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413330#discussion_r2142096644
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

what can I do to make it look better ?
