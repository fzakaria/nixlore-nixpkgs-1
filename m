From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "neomutt: 20231221 -> 20240425"
Date: Mon, 10 Jun 2024 22:03:07 +0000
Message-ID: <318819.c2159383780@nixpkgs.nixlore.dev>
In-Reply-To: <318819@nixpkgs.nixlore.dev>
References: <318819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318819#issuecomment-2159383780
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

basically the stacktrace appears to point at https://github.com/neomutt/neomutt/blob/20240425/commands.c#L667 and seems to be unreported upstream
