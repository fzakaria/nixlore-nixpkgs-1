From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterm: init at 6.0.4
Date: Mon, 30 Oct 2023 02:53:31 +0000
Message-ID: <264288.rc1375615372@nixpkgs.nixlore.dev>
In-Reply-To: <264288.patch.aba1457d5b56@nixpkgs.nixlore.dev>
References: <264288@nixpkgs.nixlore.dev> <264288.patch.aba1457d5b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264288#discussion_r1375615372
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterm/package.nix b/pkgs/by-name/pt/pterm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "pterm";
> +  version = "6.0.4";
> +
> +  buildInputs = [ libsndfile SDL wxGTK31 ];
> +
> +  src = fetchurl {
> +    url = "https://www.cyber1.org/download/linux/pterm-${version}.tar.bz2";
> +    sha256 = "sha256-0OJvoCOGx/a51Ja7n3fOTeQJEcdyn/GhaJ0NtVCyuC8=";

```suggestion
    hash = "sha256-0OJvoCOGx/a51Ja7n3fOTeQJEcdyn/GhaJ0NtVCyuC8=";
```
