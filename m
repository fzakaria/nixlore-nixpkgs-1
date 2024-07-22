From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: zed-editor: 0.141.3 -> 0.143.7
Date: Mon, 22 Jul 2024 08:36:33 +0000
Message-ID: <326453.c2242398840@nixpkgs.nixlore.dev>
In-Reply-To: <326453@nixpkgs.nixlore.dev>
References: <326453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326453#issuecomment-2242398840
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix run github:bbigras/nixpkgs/zed-editor#zed-editor`

I also push to https://app.cachix.org/cache/tmp-zed-editor . only x86_64

```sh
nix run \
  --extra-substituters https://tmp-zed-editor.cachix.org \
  --extra-trusted-public-keys tmp-zed-editor.cachix.org-1:2DQ+hjnBkcLDsmRpcjq5IY8+A88ctaZ+G7eJRisPQ8Y= \
  github:bbigras/nixpkgs/zed-editor#zed-editor
```
