From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.{pattern-arrows,cheapskate,aeson-better-errors:}: unbreak
Date: Tue, 19 Mar 2024 21:22:56 +0000
Message-ID: <297265.c2008158674@nixpkgs.nixlore.dev>
In-Reply-To: <297265@nixpkgs.nixlore.dev>
References: <297265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297265#issuecomment-2008158674
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a huge fan of having these patches here but (a) these packages are not maintained upstream and (b) they're just a single line changes to include imports that used to be re-exported from base in old mtl versions
