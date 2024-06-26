From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless service fails to connect to Postgresql over IP after 2.10.1 update.
Date: Wed, 26 Jun 2024 16:39:32 +0000
Message-ID: <322596.c2192175061@nixpkgs.nixlore.dev>
In-Reply-To: <322596@nixpkgs.nixlore.dev>
References: <322596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322596#issuecomment-2192175061
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, NixOS containers (systemd nspawn, not OCI).
Postgres shows no connection attempts (validated with other services, they do show).
I've tried both YES (capital) and true, the error was the exact same with no extra information.
