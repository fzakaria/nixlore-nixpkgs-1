From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify pkg.override and drv.overrideAttrs
Date: Sat, 22 Apr 2023 05:07:06 +0000
Message-ID: <295039.c1988794205@nixpkgs.nixlore.dev>
In-Reply-To: <295039@nixpkgs.nixlore.dev>
References: <295039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295039#issuecomment-1988794205
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Open question: how does cross compilation splicing fit into this picture?

I think there may be [some problems](https://gist.github.com/roberth/940dff88ca5f5f95949dc309dbe60a65?permalink_comment_id=4544895#gistcomment-4544895), but perhaps some of them will cease to exist before they are encountered.

Enough people seem to be getting frustrated with splicing that there is [talk](https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1403662186) of providing a much simpler alternative and seeing if people are willing to switch.  Some of those alternatives [fit very nicely](https://github.com/NixOS/nixpkgs/issues/227327#issuecomment-1518505771) with the "let `.overrideAttrs` do `.override`'s job"[^1] solution described at the top of this issue.

[^1]: Credit where due: apparently [RFC 3](https://github.com/NixOS/rfcs/pull/3) was the first to propose this, but in the context of much much larger changes to nixpkgs (including new Nix syntax).
