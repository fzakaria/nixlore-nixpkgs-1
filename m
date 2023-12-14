From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofimoji: 6.1.0 -> 6.2.0
Date: Thu, 14 Dec 2023 01:23:49 +0000
Message-ID: <270460.c1854954230@nixpkgs.nixlore.dev>
In-Reply-To: <270460@nixpkgs.nixlore.dev>
References: <270460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270460#issuecomment-1854954230
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO `with` should only be used when doing stuff like `with lib.maintainers` because everything in the following array will be a part of `lib.maintainers`. Otherwise, I use the longer way to access it, so that it's exactly clear where names are used from.
>
> I can change it back if it's not needed.

Personally, I agree, but the Nixpkgs convention seems to be to use `with lib;` and the like more freely. I think we should avoid personal style-changes in pull-requests. The Nix formatting RFC may eventually provide a consistent style-guide, <https://github.com/NixOS/rfcs/pull/166>.
