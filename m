From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 27 Jul 2024 20:37:32 +0000
Message-ID: <318727.c2254248734@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#issuecomment-2254248734
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly done with remote database support, but I don't have any easy solutions for providing database password for seafile-server and ccnet. Seahub loads its settings from a python script so we can read the password from a `passwordFile`, but seafile-server reads it directly from the configuration file in `/etc/seafile`.
Might need an activation script to make it work.
