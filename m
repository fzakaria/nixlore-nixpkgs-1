From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thcrap-steam-proton-wrapper: init at 0-unstable-2024-04-03
Date: Fri, 05 Apr 2024 14:48:11 +0000
Message-ID: <301845.rc1553791817@nixpkgs.nixlore.dev>
In-Reply-To: <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
References: <301845@nixpkgs.nixlore.dev> <301845.patch.b0fbe664b2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301845#discussion_r1553791817
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix b/pkgs/by-name/th/thcrap-steam-proton-wrapper/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tactikauan";
> +    repo = "thcrap-steam-proton-wrapper";
> +    rev = "2b636c3f5f1ce1b9b41f731aa9397aa68d2ce66b";
> +    sha256 = "sha256-J2O8F75NMdsxSaNVr8zLf+vLEJE6CHqWQIIscuuJZ3o=";
> +  };
> +
> +  buildInputs = [subversion];

```suggestion
  buildInputs = [ subversion ];
```
