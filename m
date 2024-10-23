From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 05:44:16 +0000
Message-ID: <350608.c2430961446@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2430961446
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would leave ruff as it is - top level package and build separate ruff python pacakge that uses the top-level ruff package. Is there any problem with that approach?
