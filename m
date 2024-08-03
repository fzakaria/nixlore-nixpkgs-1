From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packetry: init at 0.1.0
Date: Sat, 03 Aug 2024 21:34:18 +0000
Message-ID: <332070.rc1702913832@nixpkgs.nixlore.dev>
In-Reply-To: <332070.patch.7871a4460a24@nixpkgs.nixlore.dev>
References: <332070@nixpkgs.nixlore.dev> <332070.patch.7871a4460a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332070#discussion_r1702913832
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "packetry";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "greatscottgadgets";
> +    repo = pname;

Please replace uses of `pname` with the actual package name, for further details please see #277994.
```suggestion
    repo = "packetry";
```
