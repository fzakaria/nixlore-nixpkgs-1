From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskellPackages: remove several old overrides
Date: Fri, 16 Aug 2024 13:11:53 +0000
Message-ID: <334976.c2293485439@nixpkgs.nixlore.dev>
In-Reply-To: <334976@nixpkgs.nixlore.dev>
References: <334976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334976#issuecomment-2293485439
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is awesome. Do you have some kind of automation to do this?^^

Not yet, still experimenting a bit. I basically just grabbed the overrides self-dated 2023 or earlier since those had good odds and did trivial easy to test removals. 

I do have a WIP build-list-of-packages-against-list-of-package-sets I sometimes use if checking more than just `haskellPackages`
