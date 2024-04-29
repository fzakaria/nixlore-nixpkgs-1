From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Mon, 29 Apr 2024 21:13:48 +0000
Message-ID: <283285.rc1583784461@nixpkgs.nixlore.dev>
In-Reply-To: <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev> <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#discussion_r1583784461
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrome-remote-desktop/package.nix b/pkgs/by-name/ch/chrome-remote-desktop/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +, xorg
> +}:
> +
> +let
> +  replacePrefix = "/opt/google/chrome-remote-desktop";
> +in
> +stdenvNoCC.mkDerivation rec {
> +  name = "chrome-remote-desktop";

```suggestion
  pname = "chrome-remote-desktop";
```

or any special reason to use `name` here?
