From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Wed, 26 Mar 2025 15:43:34 +0000
Message-ID: <390885.c2754888169@nixpkgs.nixlore.dev>
In-Reply-To: <390885@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#issuecomment-2754888169
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will investigate and try to fix the issue in the upcoming days.

It was easier than I thought - GCC14 compatibility - fix in https://github.com/NixOS/nixpkgs/pull/393413
