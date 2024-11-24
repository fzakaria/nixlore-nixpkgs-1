From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.4.3 -> 3.1.0
Date: Sun, 24 Nov 2024 15:09:23 +0000
Message-ID: <357991.rc1855471879@nixpkgs.nixlore.dev>
In-Reply-To: <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
References: <357991@nixpkgs.nixlore.dev> <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357991#discussion_r1855471879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "binwalk";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ReFirmLabs";
> +    repo = "binwalk";
> +    rev = "4c71ce48bda3c8f0214d56ad6c18c3a833a8dd29";

```suggestion
    rev = "refs/tags/v${version}";
```
