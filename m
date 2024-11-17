From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some haskellPackages on x86_64-darwin have a broken package db due to store corruption on a Hydra builder
Date: Sun, 17 Nov 2024 16:14:14 +0000
Message-ID: <356741.c2481338883@nixpkgs.nixlore.dev>
In-Reply-To: <356741@nixpkgs.nixlore.dev>
References: <356741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356741#issuecomment-2481338883
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin stdenv should contain `gnugrep` by default. Probably worth investigating why it's missing in that case.
