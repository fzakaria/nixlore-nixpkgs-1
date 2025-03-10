From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yaya-hedgehog: remove dependency override
Date: Mon, 10 Mar 2025 15:16:47 +0000
Message-ID: <388573.c2710948892@nixpkgs.nixlore.dev>
In-Reply-To: <388573@nixpkgs.nixlore.dev>
References: <388573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388573#issuecomment-2710948892
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I should have mentioned this, and @maralorn has this context, but for anyone else who comes across this PR …

The other breakage has been fixed in Hackage, and should propagate to `haskell-updates` shortly. The change here has been tested against the fixed versions (see https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2708944457).
