From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: misc fixes
Date: Wed, 31 Jan 2024 18:50:30 +0000
Message-ID: <284652.rc1473314337@nixpkgs.nixlore.dev>
In-Reply-To: <284652.rc1469281732@nixpkgs.nixlore.dev>
References: <284652@nixpkgs.nixlore.dev> <284652.rc1469281732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284652#discussion_r1473314337
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -30,18 +30,19 @@ runCommand testName {
>          }
>          package.meta;
>    } ''
> +    touch "$out"

Probably a bit too many options then… Let's leave it as is for now.
