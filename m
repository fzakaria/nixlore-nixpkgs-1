From: "galderz" <galderz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify support for jdk23 on darwin/aarch64
Date: Thu, 30 Jan 2025 11:33:11 +0000
Message-ID: <377908.c2624243813@nixpkgs.nixlore.dev>
In-Reply-To: <377908@nixpkgs.nixlore.dev>
References: <377908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377908#issuecomment-2624243813
X-GitHub-Login: galderz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But somehow depending on `jdk23` brings that in:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShellNoCC {
  packages = [
    pkgs.autoconf
    pkgs.jdk23
  ];
}
```
