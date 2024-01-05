From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protolint: 0.37.1 -> 0.47.4
Date: Fri, 05 Jan 2024 04:35:05 +0000
Message-ID: <278774.rc1442488068@nixpkgs.nixlore.dev>
In-Reply-To: <278774.patch.2d16d1876bdf@nixpkgs.nixlore.dev>
References: <278774@nixpkgs.nixlore.dev> <278774.patch.2d16d1876bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278774#discussion_r1442488068
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protolint/default.nix b/pkgs/development/tools/protolint/default.nix
> @@ -1,16 +1,16 @@
> [...]
> +  version = "0.47.4";
>  
>    src = fetchFromGitHub {
>      owner = "yoheimuta";
>      repo = pname;
> -    rev = "6aa30515838cc0adf7c76a9461f52bdc713f2e9f";
> -    sha256 = "sha256-oKGA5FZpT3E5G7oREGAojdu4Xn8JPd7IYwfueK9QA34=";
> +    rev = "2f86d18771d823c48735989d3f82793e520a842e";

Minor nit:
```
rev = "v${version}";
hash = "sha256-OfAkqShUAC84buWhQffvIF5i6maPSWKa9nr5hhUwV6Y=";
```
