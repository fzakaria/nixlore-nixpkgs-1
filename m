From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsort: init at 0.6.0
Date: Sat, 31 May 2025 19:01:00 +0000
Message-ID: <412669.r2884461026@nixpkgs.nixlore.dev>
In-Reply-To: <412669@nixpkgs.nixlore.dev>
References: <412669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412669#pullrequestreview-2884461026
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the really quick adaptions!

I have one more small suggestion, which I didn't catch earlier.

You can also think about adding `updateScript = nix-update-script { }` to receive automatic update PRs when a new version is released. But this is not needed and rather a recommendation from my side.
