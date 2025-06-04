From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tp_smapi: 0.43 -> 0.44-unstable-2025-05-26; remove update script
Date: Wed, 04 Jun 2025 22:45:44 +0000
Message-ID: <414031.rc2127557256@nixpkgs.nixlore.dev>
In-Reply-To: <414031.patch.3e454d9affa7@nixpkgs.nixlore.dev>
References: <414031@nixpkgs.nixlore.dev> <414031.patch.3e454d9affa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414031#discussion_r2127557256
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tp_smapi/default.nix b/pkgs/os-specific/linux/tp_smapi/default.nix
> @@ -2,37 +2,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "linux-thinkpad";
>      repo = "tp_smapi";
> -    rev = "tp-smapi/${version}";
> -    sha256 = "1rjb0njckczc2mj05cagvj0lkyvmyk6bw7wkiinv81lw8m90g77g";
> +    rev = "a6122c0840c36bf232250afd1da30aaedaf24910";
> +    sha256 = "sha256-4bVyhTVj29ni9hduN20+VEl5/N0BAoMNMBw+k4yl8Y0=";

```suggestion
    hash = "sha256-4bVyhTVj29ni9hduN20+VEl5/N0BAoMNMBw+k4yl8Y0=";
```
Nit while we're updating this line
