From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Wed, 08 Jul 2026 15:28:44 +0000
Message-ID: <420636.rc3545247127@nixpkgs.nixlore.dev>
In-Reply-To: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev> <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#discussion_r3545247127
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +crystal.buildCrystalPackage rec {
> +  pname = "exfetch";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";

```suggestion
  src = fetchFromCodeberg {
```
We have a new specialized fetcher for codeberg
