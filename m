From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Wed, 23 Jul 2025 19:25:15 +0000
Message-ID: <420955.r3048706364@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#pullrequestreview-3048706364
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

However, upon further review, I cannot recommend that this package is merged. It has 0 stars on GitHub and does not have much development history. Rust applications are very expensive to build and package in Nixpkgs, and it is not worth the computer/storage costs for us to package it only for one user.
