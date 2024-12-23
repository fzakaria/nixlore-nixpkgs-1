From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objfw: add passthru test
Date: Mon, 23 Dec 2024 10:18:02 +0000
Message-ID: <366484.rc1895574101@nixpkgs.nixlore.dev>
In-Reply-To: <366484.rc1895244048@nixpkgs.nixlore.dev>
References: <366484@nixpkgs.nixlore.dev> <366484.rc1895244048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366484#discussion_r1895574101
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -30,6 +32,47 @@ clangStdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  passthru.tests = {
> +    build-hello-world = clangStdenv.mkDerivation {

Ok, I will make that change in a future PR. Thanks for merging!
