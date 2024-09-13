From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.radian: 0.6.12 -> 0.6.13
Date: Fri, 13 Sep 2024 08:49:29 +0000
Message-ID: <341405.r2302522684@nixpkgs.nixlore.dev>
In-Reply-To: <341405@nixpkgs.nixlore.dev>
References: <341405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341405#pullrequestreview-2302522684
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, I commented too soon earlier, please add `setuptools-scm` to `build-system`. Currently `setuptools` pulls it in but that may change, so best to have them both explicitly.
