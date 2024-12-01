From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.8.0 -> 0.8.1
Date: Sun, 01 Dec 2024 15:40:45 +0000
Message-ID: <360065.c2509826265@nixpkgs.nixlore.dev>
In-Reply-To: <360065@nixpkgs.nixlore.dev>
References: <360065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360065#issuecomment-2509826265
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though the number of package rebuilds (shown by ofborg and `nixpkgs-review`) is low, all of the nixos tests are affected by this change.

Just for my own information, is `ruff` used by default in the NixOS test to format and check the python files?
