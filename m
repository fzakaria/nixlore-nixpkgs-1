From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Birdtray hard codes a default path
Date: Tue, 27 Feb 2024 13:31:42 +0000
Message-ID: <291745.c1966559722@nixpkgs.nixlore.dev>
In-Reply-To: <291745@nixpkgs.nixlore.dev>
References: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745#issuecomment-1966559722
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally the package should manage this e.g. via [`OPT_THUNDERBIRD_CMDLINE`](https://github.com/gyunaev/birdtray/blob/7261ff0c139b98cf7cf9a1c8727ab74dee82756d/src/utils.cpp#L199).

That's only going to set the _default_, and will become wrong if the thunderbird storepath changes, because the config will not update even if the default does.
