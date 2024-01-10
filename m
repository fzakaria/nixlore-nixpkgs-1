From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Wed, 10 Jan 2024 21:04:33 +0000
Message-ID: <279958.r1814171992@nixpkgs.nixlore.dev>
In-Reply-To: <279958@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#pullrequestreview-1814171992
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@slam-bert Thanks for the contribution. Two remarks from my side:

Could you sqash your two commits into one and also use `
rmg: init at 0.5.4` as the commit message.

Also just adding a `default.nix` for the package to where you added it doesn't make it available in nixpkgs. You either have to make an entry in `all-packages.nix`. Or even better move it to the [`by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) hirarchy. This is quite new and there is is enough to just add it as you did. Check the [README](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md) for where exactly to put it.
