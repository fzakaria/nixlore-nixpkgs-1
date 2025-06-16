From: "link00000000" <link00000000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcon-cli: init at 1.7.0
Date: Mon, 16 Jun 2025 01:44:13 +0000
Message-ID: <417108.rc2148916910@nixpkgs.nixlore.dev>
In-Reply-To: <417108.rc2148907837@nixpkgs.nixlore.dev>
References: <417108@nixpkgs.nixlore.dev> <417108.rc2148907837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417108#discussion_r2148916910
X-GitHub-Login: link00000000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcon-cli/package.nix b/pkgs/by-name/rc/rcon-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  subPackages = [ "cmd/gorcon" ];
> +
> +  ldflags = [
> +    "-X main.Version=${version}"
> +  ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = lazygit; };

Oops, thanks! I was using the lazygit package as a template and forgot to update that.
