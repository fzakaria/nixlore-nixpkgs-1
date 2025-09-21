From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavinmq: init at 2.4.1
Date: Sun, 21 Sep 2025 11:26:11 +0000
Message-ID: <418193.rc2366185806@nixpkgs.nixlore.dev>
In-Reply-To: <418193.patch.73977627c770@nixpkgs.nixlore.dev>
References: <418193@nixpkgs.nixlore.dev> <418193.patch.73977627c770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418193#discussion_r2366185806
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavinmq/package.nix b/pkgs/by-name/la/lavinmq/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    cp ${elements-js} static/js/lib/web-components.min.js
> +    cp ${elements-css} static/js/lib/styles.min.css
> +  '';
> +
> +  # Tests are flaky
> +  doCheck = false;
> +
> +  # Default installCheckPhase fails.

This does not open installCheck, please remove it if you do not need it
