From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.5.7 -> 0.6.0
Date: Mon, 23 Dec 2024 13:48:22 +0000
Message-ID: <363956.c2559743259@nixpkgs.nixlore.dev>
In-Reply-To: <363956@nixpkgs.nixlore.dev>
References: <363956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363956#issuecomment-2559743259
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely seems to work fine for me on aarch64-darwin too. 

```
[cmullan@mbp] ~/workspace/nixpkgs master
> nix run .#dioxus-cli -- new project                                                                                        (took 4s) 13:45:36
✔ 🤷   Which sub-template should be expanded? · Workspace
✔ 🤷   Do you want to use Dioxus Fullstack? · true
✔ 🤷   Do you want to use Dioxus Router? · true
```
