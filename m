From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.cabalSdist.localFromCabalSdist: prevent unnecessary rebuilds
Date: Fri, 21 Jun 2024 16:07:33 +0000
Message-ID: <321246.c2183035531@nixpkgs.nixlore.dev>
In-Reply-To: <321246@nixpkgs.nixlore.dev>
References: <321246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321246#issuecomment-2183035531
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I think it should be fixable if a fileset expression is used instead of `./local` as well. Maybe the parent expression can just override the local derivation to use this source instead of changing it ad hoc in *generated*.nix which would be difficult to update anyways after the manual changes.
