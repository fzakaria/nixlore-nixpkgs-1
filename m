From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Wed, 25 Jun 2025 22:43:33 +0000
Message-ID: <419729.c3006448735@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#issuecomment-3006448735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka 

> r-ryantm can update it just fine with its default update script

However, this prevents the use of the `maintainers/scripts/update.nix`

```shellsession
$ nix-shell maintainers/scripts/update.nix --argstr package "triforce-lv2"

error: Package with an attribute name `triforce-lv2` does not have a `passthru.updateScript` attribute defined.
```
