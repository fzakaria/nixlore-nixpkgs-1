From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sat, 25 Jan 2025 17:40:56 +0000
Message-ID: <371032.c2614042813@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2614042813
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pinboard-notes-backup depends on req, which depends on http-api-data, which requires base &lt; 4.21, so that’s preventing this package from compiling with this version of GHC. This is being tracked at fizruk/http-api-data#147 (and there’s a PR open at fizruk/http-api-data#146).
