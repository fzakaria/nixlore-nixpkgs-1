From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: misc fixes
Date: Mon, 29 Jan 2024 14:58:06 +0000
Message-ID: <284652.rc1469720334@nixpkgs.nixlore.dev>
In-Reply-To: <284652.rc1469281732@nixpkgs.nixlore.dev>
References: <284652@nixpkgs.nixlore.dev> <284652.rc1469281732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284652#discussion_r1469720334
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -30,18 +30,19 @@ runCommand testName {
>          }
>          package.meta;
>    } ''
> +    touch "$out"

Got in as part of https://github.com/NixOS/nixpkgs/pull/284740
