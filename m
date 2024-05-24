From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Apply fix for memory issues
Date: Fri, 24 May 2024 10:48:27 +0000
Message-ID: <314043.c2129228878@nixpkgs.nixlore.dev>
In-Reply-To: <314043@nixpkgs.nixlore.dev>
References: <314043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314043#issuecomment-2129228878
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this perhaps be a release blocker?

Maybe? Without at least this, the Lomiri DE's shell & system settings are unbuildable: https://hydra.nixos.org/eval/1806508?filter=lomiri&compare=1806495

Next glib release that would ship this is planned after 24.05 release AFAICT, ~ 06.06.: https://gitlab.gnome.org/GNOME/glib/-/milestones/140

Don't know if anything else is affected by this. Linked issues indicate maybe mousepad, handbrake, libreoffice-qt. Haven't checked any of them yet though.
