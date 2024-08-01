From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Thu, 01 Aug 2024 23:15:45 +0000
Message-ID: <330897.rc1700991921@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.18258fbd151f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1700991921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "nfd";
> +  version = "24.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = "NFD";
> +    rev = "NFD-${version}";
> +    hash = "sha256-iEI8iS0eLLVe6PkOiCHL3onYNVYVZ1ttmk/aWrBkDhg=";

```suggestion
    hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
```
