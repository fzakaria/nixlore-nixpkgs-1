From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libapparmor: fix cross
Date: Sat, 26 Apr 2025 13:59:55 +0000
Message-ID: <401980.c2832224538@nixpkgs.nixlore.dev>
In-Reply-To: <401980@nixpkgs.nixlore.dev>
References: <401980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401980#issuecomment-2832224538
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libapparmor` is built on staging-next so we would throw builds away. Since cross builds are not a priority I would merge to staging.
