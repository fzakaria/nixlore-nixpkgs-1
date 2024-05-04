From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator won't launch.
Date: Sat, 04 May 2024 16:40:11 +0000
Message-ID: <305779.c2094294635@nixpkgs.nixlore.dev>
In-Reply-To: <305779@nixpkgs.nixlore.dev>
References: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779#issuecomment-2094294635
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't crash now on master, but unfortunately the nwjs version bump introduces another problem where it still does not load properly with > 0.85.0 (at least for me) which may be an upstream issue since they bundle an older version with their binaries.
