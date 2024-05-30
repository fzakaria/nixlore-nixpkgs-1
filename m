From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.93.0 -> 0.94.0
Date: Thu, 30 May 2024 11:32:04 +0000
Message-ID: <315618.r2088007173@nixpkgs.nixlore.dev>
In-Reply-To: <315618@nixpkgs.nixlore.dev>
References: <315618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315618#pullrequestreview-2088007173
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With the [`dataframe`](https://github.com/nushell/nushell/pull/12889) and [`extra`](https://github.com/nushell/nushell/pull/12140) features gone, `nushellFull` should probably be removed altogether (or, at least, deprecated).

I don't know what the standard way of doing it is, between [`throw`ing an error message](https://github.com/NixOS/nixpkgs/blob/bebc70c2e74d0f7fffe7638d989bad2d2baf7c05/pkgs/top-level/aliases.nix#L673) informing of the change, showing a warning or just removing it 🤔 

https://github.com/NixOS/nixpkgs/blob/bebc70c2e74d0f7fffe7638d989bad2d2baf7c05/pkgs/top-level/all-packages.nix#L27500

Other than that, it builds fine for me. Thanks!
