From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsort: init at 0.6.0
Date: Sat, 31 May 2025 18:36:36 +0000
Message-ID: <412669.r2884447641@nixpkgs.nixlore.dev>
In-Reply-To: <412669@nixpkgs.nixlore.dev>
References: <412669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412669#pullrequestreview-2884447641
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my suggestion regarding the `finalAttrs` pattern was not clear. You do not have to put it in a let-binding.
You can have a look at this derivation: https://github.com/NixOS/nixpkgs/blob/d55cd23219f5482f507bf172f24651c15e42a23a/pkgs/by-name/up/uplosi/package.nix (just a random package I found, but it demonstrates what I want to convey/)
