From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lomiri: remove unneded options, refactor
Date: Sun, 10 Aug 2025 12:29:28 +0000
Message-ID: <418138.r3103606909@nixpkgs.nixlore.dev>
In-Reply-To: <418138@nixpkgs.nixlore.dev>
References: <418138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418138#pullrequestreview-3103606909
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

No longer does what it says on the tin, it's only a refactor now. `hardware.graphics.enable` and `fonts.enableDefaultPackages` are still getting enabled manually in this file.
