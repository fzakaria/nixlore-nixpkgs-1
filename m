From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] telepathy-logger: revert drop
Date: Fri, 25 Apr 2025 09:09:38 +0000
Message-ID: <401149.c2829824352@nixpkgs.nixlore.dev>
In-Reply-To: <401149@nixpkgs.nixlore.dev>
References: <401149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401149#issuecomment-2829824352
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ready for review?

https://github.com/NixOS/nixpkgs/pull/400308#issuecomment-2824672109
https://github.com/NixOS/nixpkgs/pull/400308#issuecomment-2824686720

As pointed out by @jtojnar , the uses that i seemingly missed (= loaded dynamically without a specifically declared package dependency) are in fact not actually present anymore. Therefore it is questionable whether this is actually needed. Until anyone has an actual declared need for `telepathy-logger` it should stay gone. If anyone has an actual need, i'll undraft this.
