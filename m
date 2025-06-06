From: "aescalera-defenseunicorns" <aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 18:25:47 +0000
Message-ID: <414375.rc2132664630@nixpkgs.nixlore.dev>
In-Reply-To: <414375.rc2132493294@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.rc2132493294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132664630
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/uds/package.nix b/pkgs/by-name/ud/uds/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  meta = {
> +    description = "A secure runtime platform for National Security. https://uds.defenseunicorns.com/";
> +    homepage = "https://uds.defenseunicorns.com/";
> +    mainProgram = "uds";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ realnedsanders ];
> +  };

Understood, I'll move it. Thank you!
