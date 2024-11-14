From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] of-dl: init at 1.7.83
Date: Thu, 14 Nov 2024 16:51:45 +0000
Message-ID: <355262.rc1842580799@nixpkgs.nixlore.dev>
In-Reply-To: <355262.patch.c3ee9d950bf4@nixpkgs.nixlore.dev>
References: <355262@nixpkgs.nixlore.dev> <355262.patch.c3ee9d950bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355262#discussion_r1842580799
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/of/of-dl/package.nix b/pkgs/by-name/of/of-dl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "of-dl";
> +  version = "1.7.83";
> +
> +  src = fetchFromGitHub {
> +    owner = "sim0n00ps";
> +    repo = "OF-DL";
> +    rev = "OFDLV1.7.83";

```suggestion
    rev = "refs/tags/OFDLV${version}";
```
