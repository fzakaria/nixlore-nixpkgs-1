From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 14:57:31 +0000
Message-ID: <346886.c2440055958@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2440055958
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The behavior is observed with recovery_target_action=promote

Right now as a work around I comment out the ensure clauses and run a nixos-rebuild test to replay the wal. It works flawlessly.
