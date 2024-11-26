From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMaven: drop
Date: Tue, 26 Nov 2024 23:02:50 +0000
Message-ID: <358562.rc1859368767@nixpkgs.nixlore.dev>
In-Reply-To: <358562.patch.80a5a929c5af@nixpkgs.nixlore.dev>
References: <358562@nixpkgs.nixlore.dev> <358562.patch.80a5a929c5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358562#discussion_r1859368767
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
> @@ -80,360 +80,3 @@ To make sure that your package does not add extra manual effort when upgrading M
> [...]
> -│           └── antlr-2.7.2.pom -> /nix/store/mv42fc5gizl8h5g5vpywz1nfiynmzgp2-antlr-2.7.2.pom
> -├── avalon-framework
> -│   └── avalon-framework
> -│       └── 4.1.3
> -│           ├── avalon-framework-4.1.3.jar -> /nix/store/iv5fp3955w3nq28ff9xfz86wvxbiw6n9-avalon-framework-4.1.3.jar
> -```
> -
> -#### Double Invocation {#double-invocation}

I think I wrote this explanation section; I think it's all pretty good advice still on learning lessons on how to integrate java with Nix.

Maybe we can retitle these sections and just remove the top.
