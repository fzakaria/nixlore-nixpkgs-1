From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: esphome
Date: Thu, 19 Dec 2024 21:13:17 +0000
Message-ID: <365717.c2555784322@nixpkgs.nixlore.dev>
In-Reply-To: <365717@nixpkgs.nixlore.dev>
References: <365717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365717#issuecomment-2555784322
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does still fail on nixpkgs-unstable with the reported failure:

```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/d3c42f187194c26d9f0309a8ecc469d6c878ce33.tar.gz -p esphome
```
