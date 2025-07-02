From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Wed, 02 Jul 2025 13:48:36 +0000
Message-ID: <409797.c3027958422@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-3027958422
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by the way: do we all agree that it makes sense to backport this change, as it is non invasive and we can start gathering experience? Or do we want to wait and meet in 4 months (25.11 release, first people will read changelog) + around 4-6 months (=8-10 months?) to get first developers making the adjustments?

I summarized some of the reasons here:
https://github.com/NixOS/nixpkgs/pull/421125#:~:text=Backport%20reasons%20for%2025.05
