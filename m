From: "positiveEV" <positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus ensure br_netfilter module is enabled
Date: Fri, 21 Mar 2025 14:51:55 +0000
Message-ID: <391390.c2743599605@nixpkgs.nixlore.dev>
In-Reply-To: <391390@nixpkgs.nixlore.dev>
References: <391390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391390#issuecomment-2743599605
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add that I am using the hardened profile. It enables the `security.lockKernelModules` option which is probably blocking Incus from loading the module.
