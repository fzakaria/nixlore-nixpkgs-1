From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] softplan-websigner: init at 2.12.1
Date: Thu, 25 Jun 2026 14:13:25 +0000
Message-ID: <411972.rc3475061577@nixpkgs.nixlore.dev>
In-Reply-To: <411972.patch.08ac8e9b1a50@nixpkgs.nixlore.dev>
References: <411972@nixpkgs.nixlore.dev> <411972.patch.08ac8e9b1a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411972#discussion_r3475061577
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softplan-websigner/package.nix b/pkgs/by-name/so/softplan-websigner/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +  # Smart card support (invoked at runtime, not via dlopen at startup)
> +  opensc,
> +  pcsclite,
> +  nss,
> +  p11-kit,
> +}:
> +
> +stdenv.mkDerivation rec {

Use finalAttrs instead
