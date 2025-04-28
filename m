From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchYarnBerryDeps
Date: Mon, 28 Apr 2025 12:14:17 +0000
Message-ID: <401777.c2835047171@nixpkgs.nixlore.dev>
In-Reply-To: <401777@nixpkgs.nixlore.dev>
References: <401777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2835047171
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
       error: undefined variable 'yarn-berry_4'
       at «string»:1:176:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (bundix) (coreutils) (diffutils) (nix-prefetch-github) (gnused) (jq) (yarn-berry_4.yarn-berry-fetcher) ]; } ""
             |                                      
```
