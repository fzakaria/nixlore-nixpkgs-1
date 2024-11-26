From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMaven: drop
Date: Tue, 26 Nov 2024 22:59:10 +0000
Message-ID: <358562.rc1859358561@nixpkgs.nixlore.dev>
In-Reply-To: <358562.patch.80a5a929c5af@nixpkgs.nixlore.dev>
References: <358562@nixpkgs.nixlore.dev> <358562.patch.80a5a929c5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358562#discussion_r1859358561
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -80,360 +80,3 @@ To make sure that your package does not add extra manual effort when upgrading M
> [...]
> -    System.out.println(result);
> -  }
> -}
> -```
> -
> -You find this demo project at [https://github.com/fzakaria/nixos-maven-example](https://github.com/fzakaria/nixos-maven-example).
> -
> -### Solving for dependencies {#solving-for-dependencies}

isn't this part not related to mvn2nix ?
