From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osmium-tool:_1.17.0_=E2=86=92_1.18.0?=
Date: Wed, 19 Mar 2025 09:46:08 +0000
Message-ID: <391155.c2735955904@nixpkgs.nixlore.dev>
In-Reply-To: <391155@nixpkgs.nixlore.dev>
References: <391155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391155#issuecomment-2735955904
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g Consider replacing `maintainers = lib.teams.geospatial.members ++ (with lib.maintainers; [ das-g ]);` with `maintainers = lib.teams.geospatial.members;`, since you are in geospatial team anyway.
