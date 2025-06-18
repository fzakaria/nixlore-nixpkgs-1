From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manifold
Date: Wed, 18 Jun 2025 13:55:54 +0000
Message-ID: <417728.c2984327088@nixpkgs.nixlore.dev>
In-Reply-To: <417728@nixpkgs.nixlore.dev>
References: <417728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417728#issuecomment-2984327088
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Did you change the cmake flags? You need to keep the existing flags too.

Oops! My mistake, I think I accidentally disabled the cross section feature rather than just the test. I copied all the build flags from the package but I disabled the wrong one.
