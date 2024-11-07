From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when using `swiftc` to build a derivation
Date: Thu, 07 Nov 2024 08:15:41 +0000
Message-ID: <354160.c2461586973@nixpkgs.nixlore.dev>
In-Reply-To: <354160@nixpkgs.nixlore.dev>
References: <354160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354160#issuecomment-2461586973
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that Swift has some sort of coupling to the SDK version yeah :( so we might need a newer Swift or something. Needs further investigation. Does `apple-sdk_14` work?
