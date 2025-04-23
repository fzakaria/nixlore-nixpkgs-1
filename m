From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: 0.48.8 -> 0.48.9
Date: Wed, 23 Apr 2025 19:05:58 +0000
Message-ID: <400632.c2825274210@nixpkgs.nixlore.dev>
In-Reply-To: <400632@nixpkgs.nixlore.dev>
References: <400632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400632#issuecomment-2825274210
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also do:

```
NIXPKGS_ALLOW_UNFREE=1 nix run github:sarahec/nixpkgs/code-cursor-stable-bump#code-cursor --impure
```

But since the original branch has been deleted, you can now run it from `NixOS/nixpkgs` by doing:

```
NIXPKGS_ALLOW_UNFREE=1 nix run github:nixos/nixpkgs#code-cursor --impure
```
