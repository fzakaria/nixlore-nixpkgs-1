From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Fri, 30 Aug 2024 23:06:53 +0000
Message-ID: <303400.c2322556430@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2322556430
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was merged in https://github.com/NixOS/nixpkgs/pull/301914 which made its way to nixpkgs unstable :) It does not build from source (as reproducibly packaging jreleaser without screwing up the version information is something that still eludes me after 5+ hours of work and likely requires patches to plugin dependencies of jreleaser), but it works :)

```
❯ nix run nixpkgs#jreleaser-cli -- --version
------------------------------------------------------------
jreleaser 1.13.1
------------------------------------------------------------
Build time:   2024-06-30 12:32:42Z
Revision:     5542956c0a386c559a22840e3d323d6b59ab9f65
JVM:          21.0.3 (N/A 21.0.3+9-nixos)
------------------------------------------------------------
```
