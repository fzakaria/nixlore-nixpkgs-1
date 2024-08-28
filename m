From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: various fixes
Date: Wed, 28 Aug 2024 09:48:35 +0000
Message-ID: <337289.c2314851863@nixpkgs.nixlore.dev>
In-Reply-To: <337289@nixpkgs.nixlore.dev>
References: <337289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337289#issuecomment-2314851863
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that breakage was intentional. Users need to explicitly pick which version of the driver they want since nvidia recommends the open one, but that is incompatible with older drivers. (16xx and earlier if I recall)
