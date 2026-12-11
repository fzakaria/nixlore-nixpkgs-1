From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Fri, 11 Dec 2026 21:06:46 +0000
Message-ID: <600034.c7634960281@nixpkgs.nixlore.dev>
In-Reply-To: <600034@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034#issuecomment-7634960281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to readme-renderer was required as otherwise I would have had to package an older version of comrak.

We could downgrade it, but then we would need to ignore some falling test.
