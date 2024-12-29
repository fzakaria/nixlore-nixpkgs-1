From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] duplicati: 2.0.8.1 -> 2.1.0.2
Date: Sun, 29 Dec 2024 20:50:41 +0000
Message-ID: <369028.c2564835468@nixpkgs.nixlore.dev>
In-Reply-To: <369028@nixpkgs.nixlore.dev>
References: <369028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369028#issuecomment-2564835468
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this blocked the 24.11 channels via https://hydra.nixos.org/job/nixos/release-24.11-small/nixpkgs.release-checks
> 
> > evaluation warning: getExe: Package "mono-6.12.0.182" does not have the meta.mainProgram attribute.  [...]

Oops. Opened https://github.com/NixOS/nixpkgs/pull/369229
