From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papertrail: 0.10.1 -> 0.11.2
Date: Thu, 19 Sep 2024 19:50:36 +0000
Message-ID: <342289.rc1767515995@nixpkgs.nixlore.dev>
In-Reply-To: <342289.patch.54a555af496c@nixpkgs.nixlore.dev>
References: <342289@nixpkgs.nixlore.dev> <342289.patch.54a555af496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342289#discussion_r1767515995
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/papertrail/default.nix b/pkgs/tools/text/papertrail/default.nix
> @@ -21,6 +21,8 @@ in stdenv.mkDerivation {
>  
>    passthru.updateScript = bundlerUpdateScript "papertrail";
>  
> +  passthru.tests.simple = callPackage ./test.nix {};

Please use `testers.testVersion`
