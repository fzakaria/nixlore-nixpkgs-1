From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update hardened profile to new recommendations
Date: Sat, 10 Feb 2024 00:51:28 +0000
Message-ID: <275579.c1936780060@nixpkgs.nixlore.dev>
In-Reply-To: <275579@nixpkgs.nixlore.dev>
References: <275579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275579#issuecomment-1936780060
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proposed a fix to set lower bounds for all options failing for `4.19` kernel as: https://github.com/NixOS/nixpkgs/pull/287610

Noticed as a hydra build failure: https://hydra.nixos.org/build/248927797
