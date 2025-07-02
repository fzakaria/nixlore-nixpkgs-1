From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11.mkDriver: use finalAttrs; use fabricmanagerVersion
Date: Wed, 02 Jul 2025 18:20:00 +0000
Message-ID: <421871.c3028888040@nixpkgs.nixlore.dev>
In-Reply-To: <421871@nixpkgs.nixlore.dev>
References: <421871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421871#issuecomment-3028888040
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with nix repl, the following prints `"570.169"` on master and `"foo"` on this pr:

```
(linuxKernel.packages.linux_6_14.nvidia_x11.overrideAttrs { version = "foo"; }).persistenced.version
```
