From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 13:00:11 +0000
Message-ID: <373563.rc1914773911@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914762243@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914762243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914773911
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ethereum";
> +    repo = "c-kzg-4844";
> +    tag = "v${version}";
> +    hash = "sha256-mpDVuAghIPplopr/mij9LSEjbVEwmZw3Agyp2DNBbNI=";
> +    fetchSubmodules = true;

I got from the previous PR. I will look into it refactoring it, another day.
