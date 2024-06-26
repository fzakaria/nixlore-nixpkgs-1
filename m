From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless service fails to connect to Postgresql over IP after 2.10.1 update.
Date: Wed, 26 Jun 2024 17:14:09 +0000
Message-ID: <322596.c2192241151@nixpkgs.nixlore.dev>
In-Reply-To: <322596@nixpkgs.nixlore.dev>
References: <322596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322596#issuecomment-2192241151
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the issue lies in the paperless requiring network to start, while nspawn needs the service to start successfully before enabling networking for it. No clear way to solve, if I try any workaround I'll reply here.
