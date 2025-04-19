From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Sat, 19 Apr 2025 14:49:59 +0000
Message-ID: <400018.c2816737168@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2816737168
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A really dirty solution would be to move postgresql into postgresql-server and set the start stop and reload scripts, so `systemctl start postgresql-server && systemctl start ppstgresql-setup`, reload ...
