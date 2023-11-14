From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emocli: init at 1.0.0
Date: Tue, 14 Nov 2023 08:33:33 +0000
Message-ID: <266900.rc1392184582@nixpkgs.nixlore.dev>
In-Reply-To: <266900.rc1390481577@nixpkgs.nixlore.dev>
References: <266900@nixpkgs.nixlore.dev> <266900.rc1390481577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266900#discussion_r1392184582
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emocli/package.nix b/pkgs/by-name/em/emocli/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    "--gcc.exe:musl-gcc"
> +    "--gcc.linkerexe:musl-gcc"
> +    "--passL:-static"
> +    "--maxLoopIterationsVM:1000000000"
> +  ];
> +  doCheck = true;
> +  EMOCLI_DATAFILE = fetchurl {
> +    url = "https://unicode.org/Public/emoji/15.1/emoji-test.txt";

@MikaelFangel 
No worries at all. I wouldn't expect you to read the source code of my project :)

Thanks for being patient with me, and thanks for reviewing my nix code!
