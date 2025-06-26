From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rsudoas
Date: Thu, 26 Jun 2025 07:54:25 +0000
Message-ID: <420074.c3007547785@nixpkgs.nixlore.dev>
In-Reply-To: <420074@nixpkgs.nixlore.dev>
References: <420074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420074#issuecomment-3007547785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered contributing this application with a pull request [by packaging it yourself](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)? If you plan on using this application on the long term, it will certainly be beneficial to have you as its maintainer. Should you need help with packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14).
> 
> (Adapted from: [#407200 (comment)](https://github.com/NixOS/nixpkgs/issues/407200#issuecomment-2881828122))
> 
> And there is a similar case just a few days earlier: [#418921](https://github.com/NixOS/nixpkgs/pull/418921).

I only have experience packaging some simple programs.  For packages like `doas` and `sudo`, often require a module to work with things such as PAM, I don't feel confident in doing so.
