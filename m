From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle firmware glob patterns
Date: Sun, 03 Dec 2023 19:37:27 +0000
Message-ID: <264052.rc1413193549@nixpkgs.nixlore.dev>
In-Reply-To: <264052.rc1413182523@nixpkgs.nixlore.dev>
References: <264052@nixpkgs.nixlore.dev> <264052.rc1413182523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264052#discussion_r1413193549
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -66,8 +66,8 @@ for module in $rootModules; do
>      fi
>  done
>  
> -mkdir -p $out/lib/firmware

We can put this line back (with a comment) if you want.  There's no harm having an empty firmware directory.
