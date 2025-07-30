From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] plover: unbork and move to by-name
Date: Wed, 30 Jul 2025 16:04:58 +0000
Message-ID: <419593.rc2243180741@nixpkgs.nixlore.dev>
In-Reply-To: <419593.rc2241030643@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev> <419593.rc2241030643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593#discussion_r2243180741
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-stroke/default.nix b/pkgs/development/python-modules/plover-stroke/default.nix

> Re your PR: I'd argue your PR had a clearly defined scope, but I still agree with the "split into multiple PRs" recommendation as it does make it easier to review in that case since each of the logical changes did not depend on each other.

I'm not sure about this.  It's possible to split, e.g. (in your PR as well) the packages `rtf-tokenizer` and `plover-stroke` from `plover`, but since nothing else uses them I'm not sure it makes the PR clearer to do so.
