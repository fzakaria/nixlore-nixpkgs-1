From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: any-sync
Date: Mon, 30 Dec 2024 13:04:45 +0000
Message-ID: <358454.c2565458663@nixpkgs.nixlore.dev>
In-Reply-To: <358454@nixpkgs.nixlore.dev>
References: <358454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358454#issuecomment-2565458663
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `any-sync` repo is a library, and consumed directly from Go as such. I assume you're interested in self-hosting the network for Anytype. If so, I have done some preliminary packaging of the required services and tools [here](https://github.com/autrimpo/nixpkgs/tree/any-sync). I still have to try deploying the network and write a NixOS module.
