From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL hardening option invalid when `dataDir` is set to `/var/lib/postgresql`
Date: Wed, 08 Jan 2025 14:09:48 +0000
Message-ID: <371680.c2577765598@nixpkgs.nixlore.dev>
In-Reply-To: <371680@nixpkgs.nixlore.dev>
References: <371680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371680#issuecomment-2577765598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are saying that the service cannot write into its own `StateDirectory`? :thinking:
