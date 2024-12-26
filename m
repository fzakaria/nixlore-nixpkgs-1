From: "424778940z" <424778940z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There is no way to let nixpkgs.buildPackages.fetchurl which is curl to use proxy
Date: Thu, 26 Dec 2024 10:40:49 +0000
Message-ID: <368285.c2562425754@nixpkgs.nixlore.dev>
In-Reply-To: <368285@nixpkgs.nixlore.dev>
References: <368285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368285#issuecomment-2562425754
X-GitHub-Login: 424778940z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you read `man nix.conf`

Well, no. It never shows in search result

I'm not daily drive a NixOS, it's just one of my work related project uses it as build environment.
I have googled for hours, but it never came up. I even saw the `impureEnvVars` in source and some search result, and try to set it in shell.nix, but cannot figure out how.

The problem remains:
1. there are still too many places the user have to set proxy for
2. document still sucks, expicially when it come to use nix-shell only, everything come back from search are either for nix developers or NixOS users. which none of them apply to nix-shell use case

The thing is, not everyone encounter this very common problem is a geek or Nix pro, and they most likely couldn't care less about how it works under the hood, they just want get the job done, just search "proxy" in this repo and the nix repo, see how many results come back.

I really hope Nix could offer a simple way to let everything go through a proxy, like almost any program on Linux, **use the xxx_proxy environment**, not to set it in three different config files, which location mentioned in "flaked" documents.
