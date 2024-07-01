From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: `justStaticExecutables` doesn't work together with `enableExecutableProfiling`
Date: Mon, 01 Jul 2024 14:32:33 +0000
Message-ID: <323817.c2200328285@nixpkgs.nixlore.dev>
In-Reply-To: <323817@nixpkgs.nixlore.dev>
References: <323817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323817#issuecomment-2200328285
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that `justStaticExecutables` explicitly sets `libraryProfiling` to false in that package which explains it, but why does it do that?
