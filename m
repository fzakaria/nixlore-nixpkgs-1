From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Sat, 16 May 2026 20:50:50 +0000
Message-ID: <409878.rc3253448784@nixpkgs.nixlore.dev>
In-Reply-To: <409878.rc3252713777@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.rc3252713777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3253448784
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-drive/package.nix b/pkgs/by-name/la/lasuite-drive/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/suitenumerique/drive";
> +    changelog = "https://github.com/suitenumerique/drive/blob/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ soyouzpanda ];
> +    platforms = lib.platforms.all;

Thanks.
