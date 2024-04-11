From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Thu, 11 Apr 2024 16:25:48 +0000
Message-ID: <303225.r1994631348@nixpkgs.nixlore.dev>
In-Reply-To: <303225@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#pullrequestreview-1994631348
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

man i don't like the descriptions, but i don't really know how to phrase them better.

XDG Terminal Execution is a Spec proposal, while xdg-terminal-exec is a reference implementation of that spec.
So what are we enabling? The spec? The reference implementation? The proposal?
The configration is afaik part of the spec, so are the options for the utility? For the spec? For any xdg terminal execution utilty implementing the spec?

There are as far as I know no alternative implementations of the spec, but i think it would still make sense to add a package option.
