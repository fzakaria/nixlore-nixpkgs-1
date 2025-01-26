From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: disable leak detection in test suite
Date: Sun, 26 Jan 2025 17:07:22 +0000
Message-ID: <375214.c2614508460@nixpkgs.nixlore.dev>
In-Reply-To: <375214@nixpkgs.nixlore.dev>
References: <375214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375214#issuecomment-2614508460
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked with the latest jax / jaxlib bump to 0.5.0, and I can no longer reproduce this issue. It was probably something in the old version of jax that triggered the problem.
