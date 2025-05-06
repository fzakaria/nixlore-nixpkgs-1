From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] odoo, odoo16, 17: unbreak and update; odoo15: drop
Date: Tue, 06 May 2025 15:57:28 +0000
Message-ID: <404582.c2855117434@nixpkgs.nixlore.dev>
In-Reply-To: <404582@nixpkgs.nixlore.dev>
References: <404582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404582#issuecomment-2855117434
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @phanirithvij, i have not worked on a proper patch for nixpkgs to fix #363387 and basically moved on. If useful I allow the posted workaround code to be used as base or guide for the fix.

To be clear, the proper solution requires both creating a variant (aka older version than packaged currently on stable/unstable) of freetype-py and introducing a _new_ python package rlPyCairo. Is this allowed within the fix period for 25.05?

Especially regarding the introduction of a specific freetype-py variant, I propose someone more knowledgeable than me on python packaging takes a closer look at the situation.
