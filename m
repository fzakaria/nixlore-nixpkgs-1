From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Wed, 24 Sep 2025 17:41:29 +0000
Message-ID: <402608.rc2376560914@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2372152878@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2372152878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2376560914
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/Toporin/Satochip-Utils/blob/master/CHANGELOG.md";
> +    description = "Application that unifies the functionality of Satochip card constellation";
> +    homepage = "https://github.com/Toporin/Satochip-Utils";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;

Just because I can not test on any other platforms
