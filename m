From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.8.0 -> 0.8.1
Date: Fri, 29 Nov 2024 22:43:02 +0000
Message-ID: <360065.c2508715702@nixpkgs.nixlore.dev>
In-Reply-To: <360065@nixpkgs.nixlore.dev>
References: <360065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360065#issuecomment-2508715702
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you target staging even though this only caused 50 rebuilds?

Even though the number of package rebuilds (shown by ofborg and `nixpkgs-review`) is low, all of the nixos tests are affected by this change.
The `staging` team judged safer, and less resource-hungry a merge to `staging`.
