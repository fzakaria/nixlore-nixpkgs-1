From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ani-cli: 4.8 -> 4.9
Date: Thu, 19 Dec 2024 12:03:34 +0000
Message-ID: <366140.rc1891733135@nixpkgs.nixlore.dev>
In-Reply-To: <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
References: <366140@nixpkgs.nixlore.dev> <366140.patch.2f5d7cc9c7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366140#discussion_r1891733135
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -25,17 +25,17 @@ assert withMpv || withVlc || withIina;
> [...]
>      rev = "v${version}";
> -    hash = "sha256-vntCiWaONndjU622c1BoCoASQxQf/i7yO0x+70OxzPU=";
> +    hash = "sha256-7zuepWTtrFp9RW3zTSjPzyJ9e+09PdKgwcnV+DqPEUY=";
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> -  runtimeDependencies =
> +  runtimeDependencies =

```suggestion
  runtimeDependencies =
```
