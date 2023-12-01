From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent, fetchipfs: default to unfree
Date: Fri, 01 Dec 2023 03:00:53 +0000
Message-ID: <271210.c1835377973@nixpkgs.nixlore.dev>
In-Reply-To: <271210@nixpkgs.nixlore.dev>
References: <271210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271210#issuecomment-1835377973
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the source is free then I don't see a problem using fetchtorrent nor fetchipfs. Taking the 5 extra seconds in checking that I do not think is a tall ask. I'll reopen this, since i believe more discussion is warranted.

What if a friend sends me a derivation of Shipwright? The burden should not be put on me to check whether it is unfree or not, the tooling should.

> Read some of the discussions that took place in https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436013726.

The discussion seem to be on functionality, which i don't oppose but much rather welcome.

> then please also mark other fetchers like IPFS as unfree

Great idea!
