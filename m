From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: set services.postgresql.package in remote-databases test
Date: Thu, 19 Jun 2025 07:51:56 +0000
Message-ID: <417821.r2941966182@nixpkgs.nixlore.dev>
In-Reply-To: <417821@nixpkgs.nixlore.dev>
References: <417821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417821#pullrequestreview-2941966182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are other NixOS modules that use a similar pattern. The 2nd or 3rd match on my first grep attempt brought up `libeufin/common.nix`, which also seems to rely on the package in the same way. There are probably more, I didn't look further.

This might very well be out of scope for this PR, if you only intend to fix the mastodon module. But we'll need to do something about it in any case.
