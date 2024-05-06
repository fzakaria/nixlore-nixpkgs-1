From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Mon, 06 May 2024 21:08:32 +0000
Message-ID: <298849.c2096921612@nixpkgs.nixlore.dev>
In-Reply-To: <298849@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#issuecomment-2096921612
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK the diff has been minimized in a number of ways. The question to  @alyssais, @rhelmot and @artemist are:

1. Do we drop 13.0 and just do 14.0?
2. If so, can we get rid of all the `hostVersion` checks?
