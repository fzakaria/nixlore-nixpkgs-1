From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-i18n: init at 2.6.0
Date: Sun, 13 Jul 2025 09:50:36 +0000
Message-ID: <424323.rc2203277429@nixpkgs.nixlore.dev>
In-Reply-To: <424323.rc2202906716@nixpkgs.nixlore.dev>
References: <424323@nixpkgs.nixlore.dev> <424323.rc2202906716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424323#discussion_r2203277429
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-i18n/package.nix b/pkgs/by-name/go/go-i18n/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  vendorHash = "sha256-4Kbdj2D6eJTjZtdsFMNES3AEZ0PEi01HS73uFNZsFMA=";
> +
> +  subPackages = [
> +    "goi18n"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/nicksnyder/go-i18n/releases/tag/${finalAttrs.version}";

Thanks, changed to this
