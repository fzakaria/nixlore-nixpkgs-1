From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] maplestory-cursor: init at 1.0.0
Date: Thu, 10 Jul 2025 00:47:11 +0000
Message-ID: <423912.rc2196266776@nixpkgs.nixlore.dev>
In-Reply-To: <423912.r3003495428@nixpkgs.nixlore.dev>
References: <423912@nixpkgs.nixlore.dev> <423912.r3003495428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423912#discussion_r2196266776
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "maplestory-cursor";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Liam-Weitzel";
> +    repo = "maplestory-cursor";
> +    rev = "main";

Use tagged version or full commit hash

```suggestion
    rev = "ab043bdc2ee752141be89f6c4c4080c459d1243b";
```
