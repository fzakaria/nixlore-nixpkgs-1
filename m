From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Mon, 07 Apr 2025 14:38:49 +0000
Message-ID: <395190.rc2031394617@nixpkgs.nixlore.dev>
In-Reply-To: <395190.rc2030001897@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev> <395190.rc2030001897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#discussion_r2031394617
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sou/package.nix b/pkgs/by-name/so/sou/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Tool for exploring files in container image layers";
> +    homepage = "https://github.com/knqyf263/sou";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ nicolas-goudry ];

Fair enough, it's not ignoring me, was a personal opinion nit. I'm sending it through multi-architecture nixpkgs-review and then It'll auto-approve :)
