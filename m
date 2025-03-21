From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Fri, 21 Mar 2025 05:10:50 +0000
Message-ID: <391467.rc2006862213@nixpkgs.nixlore.dev>
In-Reply-To: <391467.rc2006040612@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.rc2006040612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2006862213
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = tsx;
> +    };
> +  };
> +
> +  meta = with lib; {

done
