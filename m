From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: add lockdownByDefault option
Date: Thu, 30 Jan 2025 15:02:54 +0000
Message-ID: <377958.c2624742072@nixpkgs.nixlore.dev>
In-Reply-To: <377958@nixpkgs.nixlore.dev>
References: <377958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377958#issuecomment-2624742072
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ I took some inspiration from your work in https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-2624618017 changing the bool option here into an option to define hardening revision. This should allow adding newer rules e.g. with a systemd update or if our philosophy changes.
I also added eval-time warnings to warn if outdated hardening is used, and made use of the attribute mapping. Do let me know what you think, this is my take on this idea.
