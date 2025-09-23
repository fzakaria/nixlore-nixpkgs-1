From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 23 Sep 2025 04:43:37 +0000
Message-ID: <418848.rc2371119846@nixpkgs.nixlore.dev>
In-Reply-To: <418848.rc2351408285@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.rc2351408285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2371119846
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +  env = {
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
> +    SKIP_LAUNCH_CHECK = true;
> +    ELECTRON = 0;
> +  };
> +
> +  configurePhase = ''

Could you add a comment saying that?
