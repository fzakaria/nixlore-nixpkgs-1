From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Fri, 20 Sep 2024 15:27:27 +0000
Message-ID: <330897.rc1768817583@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1696921441@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1696921441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1768817583
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  version = "24.07";
> +
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = lib.toUpper pname;
> +    rev = "NFD-${version}";
> +    hash = "sha256-iEI8iS0eLLVe6PkOiCHL3onYNVYVZ1ttmk/aWrBkDhg=";
> +    fetchSubmodules = true;

I managed to get it to use the lib from nixpkgs.
