From: "ibbem" <ibbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: Remove `--local-interfaces` workaround
Date: Mon, 18 Mar 2024 22:16:34 +0000
Message-ID: <292126.rc1529356087@nixpkgs.nixlore.dev>
In-Reply-To: <292126.rc1529287656@nixpkgs.nixlore.dev>
References: <292126@nixpkgs.nixlore.dev> <292126.rc1529287656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292126#discussion_r1529356087
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/lib.nix b/pkgs/build-support/agda/lib.nix
> @@ -6,7 +6,7 @@
>    * interfaceFile "Everything.agda" == "Everything.agdai"
>    * interfaceFile "src/Everything.lagda.tex" == "src/Everything.agdai"
>    */

Good catch. I have fixed the comment and remove the tests (the `rm` should be test enough).
