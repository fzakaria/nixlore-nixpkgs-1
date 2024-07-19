From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.distutils: init at 0.70.0
Date: Fri, 19 Jul 2024 10:32:06 +0000
Message-ID: <328379.c2238865186@nixpkgs.nixlore.dev>
In-Reply-To: <328379@nixpkgs.nixlore.dev>
References: <328379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328379#issuecomment-2238865186
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we add a `distutils` package that just re‐exports the version from our `setuptools` package at the right path? That avoids a mass rebuild and offers a simple path towards migrating it back into `setuptools` package during a staging cycle (but it might actually be valuable for us to know what is using `distutils`, since ideally nothing should be).
