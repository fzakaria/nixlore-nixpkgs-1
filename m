From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve "enable" descriptions
Date: Wed, 03 Apr 2024 23:21:58 +0000
Message-ID: <301325.r1978275830@nixpkgs.nixlore.dev>
In-Reply-To: <301325@nixpkgs.nixlore.dev>
References: <301325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301325#pullrequestreview-1978275830
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am also not all that convinced this needs 109 separate commits.
This is a tree-wide change.

IMHO this should be squashed.

You could also drop `lib.mdDoc` as part of this change, since it is no longer required, if you like.

And you could further improve this by using markdown/commonmark href links (`[text](https://example.com)`) to link to each project.

FYI: You can build the manual locally using `nix-build nixos/release.nix -A manual.x86_64-linux` and then open `result/share/doc/nixos/options.html` in your browser of choice.
