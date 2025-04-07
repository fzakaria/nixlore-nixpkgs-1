From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sou: init at 0.2.0
Date: Mon, 07 Apr 2025 07:37:13 +0000
Message-ID: <395190.rc2030631015@nixpkgs.nixlore.dev>
In-Reply-To: <395190.rc2030001897@nixpkgs.nixlore.dev>
References: <395190@nixpkgs.nixlore.dev> <395190.rc2030001897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395190#discussion_r2030631015
X-GitHub-Login: nicolas-goudry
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

Feels weird to disagree and just "ignore" you. I personally prefer the contrary (ie. always having `with lib.maintainers`) so that if an additional maintainer were to be added, they only have to add their name to the list (yes, I know, it’s very unlikely to happen, but still). Therefore, I’ll keep the code as is.
