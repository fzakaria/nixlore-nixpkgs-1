From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 22 Feb 2024 22:38:11 +0000
Message-ID: <290526.rc1500024480@nixpkgs.nixlore.dev>
In-Reply-To: <290526.rc1498953520@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.rc1498953520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1500024480
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chadwm/package.nix b/pkgs/by-name/ch/chadwm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, feh
> +, acpi
> +, rofi
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "chadwm";
> +  version = "unstable-2024-02-14";

this is a fairly recent change, i guess when people ask to make changes, there should be a reference to explain why
