From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cookiecutter: run tests
Date: Fri, 23 Aug 2024 14:29:50 +0000
Message-ID: <336634.c2307214713@nixpkgs.nixlore.dev>
In-Reply-To: <336634@nixpkgs.nixlore.dev>
References: <336634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336634#issuecomment-2307214713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda do you think we should prefer pytest-cov-stub over patching?

Yes. It's less likely to break.
