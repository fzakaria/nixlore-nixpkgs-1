From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perlless activation fails with missing time zone file
Date: Sat, 22 Jun 2024 16:03:59 +0000
Message-ID: <321280.c2184083403@nixpkgs.nixlore.dev>
In-Reply-To: <321280@nixpkgs.nixlore.dev>
References: <321280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321280#issuecomment-2184083403
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, that's what I meant to ask - is it a breaking change? (i.e. is it possible for someone to rely on the old behaviour?) or simply a bugfix with low chance of regressions?

Is it not a breaking change because the `system.etc.overlay.enable` option is marked as experimental (and also because the behavior before the PR was erroneous in the first place).
