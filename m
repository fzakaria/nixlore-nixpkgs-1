From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wheel: 0.44.0 -> 0.45.1, fix poetry2nix
Date: Thu, 05 Dec 2024 01:58:31 +0000
Message-ID: <361930.c2518919888@nixpkgs.nixlore.dev>
In-Reply-To: <361930@nixpkgs.nixlore.dev>
References: <361930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361930#issuecomment-2518919888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the root cause is the update of setuptools to 75.1.1 in [6b98b10](https://github.com/NixOS/nixpkgs/commit/6b98b10a65e77b7bc2f19de33a4f93d5e88546fe).

I doubt it was the update to 75.1.1. It might have been caused by the update 75.1.0 in 20d9b039377f4143d108644f0e9cd03aa9dc85fd.
