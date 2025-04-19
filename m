From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Sat, 19 Apr 2025 10:34:13 +0000
Message-ID: <400018.c2816651199@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2816651199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most modules depending on postgres have some `after = postgresql.service` in them. They could depend on certain databases or users being available already. Some of those could break with this change, right?
