From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module services.keycloak add support for plain database url connection.
Date: Sat, 29 Jun 2024 14:49:38 +0000
Message-ID: <323357.c2198219483@nixpkgs.nixlore.dev>
In-Reply-To: <323357@nixpkgs.nixlore.dev>
References: <323357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323357#issuecomment-2198219483
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that it's impossible to utilize a unix daemon socket connection due to a limitation of JDBC, but only on very early versions of JDBC. However this is not the case now, see [https://www.morling.dev/blog/talking-to-postgres-through-java-16-unix-domain-socket-channels/](). So maybe keycloak can benefit from the improvement?
