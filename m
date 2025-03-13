From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: add meta.platforms
Date: Thu, 13 Mar 2025 15:33:44 +0000
Message-ID: <389261.c2721682086@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261#issuecomment-2721682086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to generally fix this at mkMavenPackage basis.

```
 ➜ nix repl --eval-system "x86_64-darwin"
Nix 2.25.5
Type :? for help.
Loading installable ''...
Added 2 variables.
nix-repl> :l .
Added 22596 variables.

nix-repl> verapdf.meta.platforms
[
  "aarch64-darwin"
  "aarch64-linux"
  "x86_64-darwin"
  "x86_64-linux"
]
```
