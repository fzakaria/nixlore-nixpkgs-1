From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 02:10:31 +0000
Message-ID: <287908.rc1505241691@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1503450300@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1503450300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505241691
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  chmod +rw -R $_config_dir/optdiff
> +
> +  echo "Entering SillyTavern..."
> +  cd "$_config_dir/opt"
> +  echo "Starting SillyTavern..."
> +
> +  node ./server.js

It is indeed what was needed, I missed it, should be fixed now
