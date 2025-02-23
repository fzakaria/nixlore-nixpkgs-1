From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sun, 23 Feb 2025 00:04:59 +0000
Message-ID: <378705.c2676459251@nixpkgs.nixlore.dev>
In-Reply-To: <378705@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#issuecomment-2676459251
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for review/merge now (after #355087). I have updated the list of channel blocker tests to include only http01-builtin and dns01 for now. There is still some flakiness to be resolved in the webserver tests due to a missing dependency [as explained here](https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2629203727), but I can (*have to) resolve that in follow-up commits.
