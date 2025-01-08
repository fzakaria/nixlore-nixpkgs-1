From: "emgre" <emgre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 14:11:38 +0000
Message-ID: <371680.c2577770327@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2577770327
X-GitHub-Login: emgre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `StateDirectory` is just not set. My understanding from systemd documentation is that we need to either set the `ReadWritePaths` or the `StateDirectory` to make it work.
