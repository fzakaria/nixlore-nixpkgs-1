From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: accept `hash` parameter
Date: Thu, 05 Dec 2024 20:22:59 +0000
Message-ID: <342400.c2521319539@nixpkgs.nixlore.dev>
In-Reply-To: <342400@nixpkgs.nixlore.dev>
References: <342400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342400#issuecomment-2521319539
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it mean that both hash and sha256 are accepted as parameters?

Yes, [`lib.fetchers.withNormalizedHash`] converts both `hash` or `sha256` parameters into `outputHash{,Algo}`.

[`lib.fetchers.withNormalizedHash`]: https://github.com/NixOS/nixpkgs/blob/09eb3c64e8025e86d838e7624ac3063e9c698d5c/lib/fetchers.nix#L117-L188
