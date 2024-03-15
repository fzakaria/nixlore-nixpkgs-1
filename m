From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `unbound.enable`: add option `trust-ad` to resolv.conf by default
Date: Fri, 15 Mar 2024 18:25:59 +0000
Message-ID: <295804.c2000222886@nixpkgs.nixlore.dev>
In-Reply-To: <295804@nixpkgs.nixlore.dev>
References: <295804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295804#issuecomment-2000222886
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `trust-ad` should be something added by `unbound` module. Perhaps it should be set when `networking.resolvconf.useLocalResolver` is set to true in the `resolvconf` module?
