From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 06:08:14 +0000
Message-ID: <371680.c2576826147@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2576826147
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think line 635 should be (mkIf (cfg.dataDir != "/var/lib/postgresql/${cfg.package.psqlSchema}") { instead.

Line 635 in the link you gave me is `LockPersonality`, I don't think this is related.
Please give a link to a revision and line.

That being said, is ReadWritePaths set correctly?
