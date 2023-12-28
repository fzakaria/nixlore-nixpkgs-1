From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap go from source
Date: Thu, 28 Dec 2023 06:27:09 +0000
Message-ID: <277244.c1870865117@nixpkgs.nixlore.dev>
In-Reply-To: <277244@nixpkgs.nixlore.dev>
References: <277244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277244#issuecomment-1870865117
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to bootstrap go from source but that only worked for x86-linux and x86-darwin. https://github.com/NixOS/nixpkgs/pull/113230

I'd rather we just have a simple and consistent bootstrap across platforms we care about instead of needing to maintain cross platform bootstraps, chaining bootstrap versions and having to deal with uploading to tarballs.nixos.

Strong oppose, it isn't worth the hassle.
