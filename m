From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.objax: disable tests to fix build
Date: Wed, 01 Nov 2023 14:52:23 +0000
Message-ID: <264463.c1789096807@nixpkgs.nixlore.dev>
In-Reply-To: <264463@nixpkgs.nixlore.dev>
References: <264463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264463#issuecomment-1789096807
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up re-enabling the tests, skipping the one needing internet and patching the broken ones.
Made a [PR upstream](https://github.com/google/objax/pull/266) about those broken ones.
