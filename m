From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] dependency-track: 4.12.6 -> 4.12.7
Date: Sun, 27 Apr 2025 08:30:45 +0000
Message-ID: <390080.c2833323407@nixpkgs.nixlore.dev>
In-Reply-To: <390080@nixpkgs.nixlore.dev>
References: <390080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390080#issuecomment-2833323407
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, it's broken on release-24.11 for both darwin's anyway, because of nodejs_20, which is broken until the next staging cycle.
