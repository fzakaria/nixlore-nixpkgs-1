From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 05 Oct 2025 16:35:44 +0000
Message-ID: <347353.rc2404561567@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.5ae9c6959e54@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.5ae9c6959e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2404561567
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +  bcrypt = buildNpmPackage rec {
> +    pname = "bcrypt";
> +    version = "5.1.1";
> +
> +    src = fetchFromGitHub {
> +      owner = "kelektiv";
> +      repo = "node.bcrypt.js";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
