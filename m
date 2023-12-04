From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Mon, 04 Dec 2023 17:51:18 +0000
Message-ID: <272092.rc1414271124@nixpkgs.nixlore.dev>
In-Reply-To: <272092.r1763049513@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.r1763049513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1414271124
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkclipblock/default.nix b/pkgs/tools/misc/gtkclipblock/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "3.5.2b";
> +    sha256 = "sha256-2ftEV3TMS3HT7f96k+Pwt3Mm31fVEXcHpcbbz05jycU=";
> +  };
> +  source = fetchFromGitHub {
> +    owner = "notpeelz";
> +    repo = "gtkclipblock";
> +    rev = "v0.2.2";
> +    sha256 = "sha256-ok/D7M0KekN8zf8AzhcOLtedbYVRHHv3m9zEHsJfcPM=";

```suggestion
    hash = "sha256-ok/D7M0KekN8zf8AzhcOLtedbYVRHHv3m9zEHsJfcPM=";
```
