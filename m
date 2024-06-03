From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 4.3.0 -> 4.3.1
Date: Mon, 03 Jun 2024 00:18:55 +0000
Message-ID: <315555.c2144077412@nixpkgs.nixlore.dev>
In-Reply-To: <315555@nixpkgs.nixlore.dev>
References: <315555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315555#issuecomment-2144077412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build timed out, but CI ran most of it, so I'm hopeful it will build successfully on Hydra, especially since it is a minor version bump. The `nixos.tests.musescore` OTH is [not working also on Hydra](https://hydra.nixos.org/build/262029159#tabs-summary) (with previous Musescore versions), that is fixed now.

Will merge after at least Linux CI is green.
