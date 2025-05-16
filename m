From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.116.0 -> 1.117.1
Date: Fri, 16 May 2025 01:36:19 +0000
Message-ID: <406559.rc2092184074@nixpkgs.nixlore.dev>
In-Reply-To: <406559.patch.aea3c8be1f6b@nixpkgs.nixlore.dev>
References: <406559@nixpkgs.nixlore.dev> <406559.patch.aea3c8be1f6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406559#discussion_r2092184074
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -57,6 +57,7 @@ buildGoModule (finalAttrs: {
>      #
>      # This appears to be some kind of test server for development purposes only.
>      rm -f app/vmui/packages/vmui/web/{go.mod,main.go}
> +    substituteInPlace go.mod --replace-fail "go 1.24.3" "go 1.24.2"

This should be removed now that nixpkgs master has go 1.24.3.
