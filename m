From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module services.keycloak add support for plain database url connection.
Date: Sat, 29 Jun 2024 14:22:03 +0000
Message-ID: <323357.c2198212108@nixpkgs.nixlore.dev>
In-Reply-To: <323357@nixpkgs.nixlore.dev>
References: <323357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323357#issuecomment-2198212108
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I checked, db-url was simply composed from the other parameters, so they were basically interchangeable. I looked at using unix sockets with peer auth, but it wasn't supported then. If it is now, we should switch to it.
