From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komac: add shell completions
Date: Thu, 05 Dec 2024 19:32:17 +0000
Message-ID: <362157.rc1871970871@nixpkgs.nixlore.dev>
In-Reply-To: <362157.rc1871944590@nixpkgs.nixlore.dev>
References: <362157@nixpkgs.nixlore.dev> <362157.rc1871944590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362157#discussion_r1871970871
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -53,6 +57,13 @@ rustPlatform.buildRustPackage {
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    versionCheckProgram = "${placeholder "out"}/bin/komac";
>  
> +  postInstall = ''

Thanks for pointed out 🙏 Updated in https://github.com/NixOS/nixpkgs/pull/362157/commits/a8fd645b081993fc61264d7ba48cad748cfa39df
I think, I should learn this thing in https://github.com/NixOS/nixpkgs/pull/356548, but I didn't actually understand 🙇‍♂️ https://github.com/NixOS/nixpkgs/blob/e19e156796ad04a533f9bbaba27f13289783c137/doc/hooks/installShellFiles.section.md?plain=1#L87-L110
