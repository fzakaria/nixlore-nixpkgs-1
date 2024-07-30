From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 13:19:47 +0000
Message-ID: <330897.rc1696953105@nixpkgs.nixlore.dev>
In-Reply-To: <330897.rc1696918923@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.rc1696918923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696953105
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndn-tools/package.nix b/pkgs/by-name/nd/ndn-tools/package.nix
> @@ -1,39 +1,39 @@
> [...]
> -  buildInputs = [ libpcap ndn-cxx openssl ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    sphinx
> +    wafHook
> +  ];
> +  buildInputs = [
> +    dpkg

Removed
