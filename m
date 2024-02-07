From: "lub-dub" <lub-dub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding HTcondor 23.3.0 and scitoken-cpp 1.1.0
Date: Wed, 07 Feb 2024 20:14:24 +0000
Message-ID: <287034.c1932792543@nixpkgs.nixlore.dev>
In-Reply-To: <287034@nixpkgs.nixlore.dev>
References: <287034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287034#issuecomment-1932792543
X-GitHub-Login: lub-dub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could drop the scitokens package with `-DWITH_SCITOKENS=OFF`

Correct but without support for scitokens its not really useful to run in production.
