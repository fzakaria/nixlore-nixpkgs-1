From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 16:39:37 +0000
Message-ID: <262731.c1775590608@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775590608
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To give some additional context: @DavHau , @Lassulus and me worked on this in person and discussed and iterated on the API.

and you all thought merging in `nix` wasn't desirable here? i'm thinking about this from the perspective of someone who isn't familiar with `tmpfiles` (read: almost everyone outside of the nixos world? `tmpfiles` has not caught on in other distros or upstream to the extent it has with us, and even with us you'll see many people get confused (hence why this PR is a good idea) ) and i keep coming back to "simple is good"

i guess we're just disagreeing on what we use as examples to justify "consistent"... i see your point, i see my point... both are valid :thinking:
