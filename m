From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] odoo, odoo16, 17: unbreak and update; odoo15: drop
Date: Tue, 06 May 2025 08:23:37 +0000
Message-ID: <404582.c2853684160@nixpkgs.nixlore.dev>
In-Reply-To: <404582@nixpkgs.nixlore.dev>
References: <404582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404582#issuecomment-2853684160
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odoo16, odoo17 needs further testing because I only checked that the `nixosTests.odoo16, nixosTests.odoo17` passed and did no thorough tests whether it breaks at runtime (due to updating python to 3.11 from 3.10).

odoo16 especially uses python3.9 in the docker image.
