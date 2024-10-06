From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cpufrequtils
Date: Sun, 06 Oct 2024 05:08:26 +0000
Message-ID: <346792.c2395296819@nixpkgs.nixlore.dev>
In-Reply-To: <346792@nixpkgs.nixlore.dev>
References: <346792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346792#issuecomment-2395296819
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can replicate with `nix-build -A cpufrequtils.src --check`

Hash from `http://ftp.be.debian.org/pub/linux/utils/kernel/cpufreq/sha256sums.asc` is `4e9d9cd5eb573d5b4c82bcb28a8b36f9ca8e780436bc78b1f90c404888445a76` which is `sha256-Tp2c1etXPVtMgryyios2+cqOeAQ2vHix+QxASIhEWnY=` after `nix hash to-sri --type sha256` though
