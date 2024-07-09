From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-redis-lock: fix tests for django support
Date: Tue, 09 Jul 2024 23:32:47 +0000
Message-ID: <325600.c2218984017@nixpkgs.nixlore.dev>
In-Reply-To: <325600@nixpkgs.nixlore.dev>
References: <325600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325600#issuecomment-2218984017
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please expose the django extra through `optional-dependencies`, remove `withDjango` and concat `optional-depdenencies.django` to `nativeCheckInputs`.
