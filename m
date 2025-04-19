From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Sat, 19 Apr 2025 10:43:54 +0000
Message-ID: <400018.c2816654147@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2816654147
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that is something I haven't thought about. Maybe we could introduce a target for postgres or update all dependencies intree to depend on the setup unit.
For out of tree usages, a non braking solution would be to use `postgresql.service` for the setup unit and create a new unit for the serve itself.
