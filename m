From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix repl with channels
Date: Thu, 08 Aug 2024 02:44:20 +0000
Message-ID: <332705.c2274844246@nixpkgs.nixlore.dev>
In-Reply-To: <332705@nixpkgs.nixlore.dev>
References: <332705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332705#issuecomment-2274844246
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note:
```
nix repl --file '<nixpkgs/nixos>'
```
and
```
nix repl '<nixpkgs/nixos>'
```
both are not working with Nix 2.3
