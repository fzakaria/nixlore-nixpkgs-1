From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 21:28:38 +0000
Message-ID: <336454.c2319047355@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2319047355
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of dropping the urls, nor prescribing a lint/some review process to try and prepare for link breakage. If we don't care about downstream users who override the expression (and likely don't care about `meta` anyway), a simple CI check that validates that the url is valid should suffice. If you bump to unstable its on you to figure out the urls
