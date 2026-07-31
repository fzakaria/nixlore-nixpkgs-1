From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Fri, 31 Jul 2026 19:57:55 +0000
Message-ID: <339195.c5146935293@nixpkgs.nixlore.dev>
In-Reply-To: <339195@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#issuecomment-5146935293
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could potentially also generate ALTER DATABASE commands for anything that can be changed after creating the database (see https://www.postgresql.org/docs/current/sql-alterdatabase.html), but that may over-complicate things since we can't do that for every parameter.

Including rollbacks? Because that's what NixOS usually guarantees.
