From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: getPluginList helper
Date: Tue, 15 Apr 2025 11:38:17 +0000
Message-ID: <398815.c2804752704@nixpkgs.nixlore.dev>
In-Reply-To: <398815@nixpkgs.nixlore.dev>
References: <398815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398815#issuecomment-2804752704
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luckily we have a plugin with a new version to test

```console
$ nix run github:nix-community/nixpkgs-update -- update 'dprint-plugins.g-plane-markup_fmt 0.19.0 0.19.1'
... suceeds ...
```
