From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: 2.4.3 -> 3.1.0
Date: Sun, 24 Nov 2024 16:49:50 +0000
Message-ID: <357991.rc1855491305@nixpkgs.nixlore.dev>
In-Reply-To: <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
References: <357991@nixpkgs.nixlore.dev> <357991.patch.2c8074dfa79e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357991#discussion_r1855491305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "binwalk";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ReFirmLabs";
> +    repo = "binwalk";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-5RgjspfTiiLyIyxr9BEHSlmjlWP02MKuSkMlQS482/E=";

```suggestion
    hash = "sha256-em+jOnhCZH5EEJrhXTHmxiwpMcBr5oNU1+5IJ1H/oco=";
```
