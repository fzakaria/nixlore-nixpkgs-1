From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chadwm: init at 0-unstable-2024-02-14
Date: Thu, 22 Feb 2024 09:42:10 +0000
Message-ID: <290526.rc1498953520@nixpkgs.nixlore.dev>
In-Reply-To: <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
References: <290526@nixpkgs.nixlore.dev> <290526.patch.435972caf8b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290526#discussion_r1498953520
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

```suggestion
  version = "0-unstable-2024-02-14";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
