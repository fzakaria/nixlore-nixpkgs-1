From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Sat, 05 Jul 2025 15:53:48 +0000
Message-ID: <404962.rc2187399325@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2187399325
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Self-hosted bookmark manager";
> +    homepage = "https://github.com/sissbruecker/linkding";
> +    changelog = "https://github.com/sissbruecker/linkding/blob/v${version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Depending on the way the dice fall regarding the e2e tests, this package can also run on darwin, I think.
