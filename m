From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.system-fileio
Date: Wed, 07 May 2025 18:21:35 +0000
Message-ID: <404867.c2859776260@nixpkgs.nixlore.dev>
In-Reply-To: <404867@nixpkgs.nixlore.dev>
References: <404867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404867#issuecomment-2859776260
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like incorrect settings for the generation of test cases in their test suite maybe.

However, I'm not sure we should care and just mark this as broken, given that it has been deprecated by upstream.
