From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 24.05]: toot: 0.42.0 -> 0.47.0
Date: Tue, 10 Dec 2024 21:11:20 +0000
Message-ID: <359547.c2532900333@nixpkgs.nixlore.dev>
In-Reply-To: <359547@nixpkgs.nixlore.dev>
References: <359547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359547#issuecomment-2532900333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails evaluation because `term-image` doesn't exist in 24.05, yet. It was introduced in #347924.
