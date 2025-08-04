From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Mon, 04 Aug 2025 09:36:56 +0000
Message-ID: <416840.c3149831268@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#issuecomment-3149831268
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested;
> -    discourse

FYI, while this fixed evaluation of the discourse test, it reproducibly won't succeed even though it did on the last eval a few weeks ago:
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.discourse.x86_64-linux

(I'm not interested really; I just noticed by accident, as the test appeared in newly added jobs now.)
