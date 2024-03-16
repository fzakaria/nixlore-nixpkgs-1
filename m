From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prismlauncher is using software rendering after update
Date: Sat, 16 Mar 2024 10:01:00 +0000
Message-ID: <296277.c2001934775@nixpkgs.nixlore.dev>
In-Reply-To: <296277@nixpkgs.nixlore.dev>
References: <296277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296277#issuecomment-2001934775
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you re-set the Java runtime in Prism Launcher? It might be using an older JVM, as it sadly doesn't update automatically whenever the JRE derivation changes.
