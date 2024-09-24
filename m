From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: 3.1.2 -> 3.1.4
Date: Tue, 24 Sep 2024 13:39:49 +0000
Message-ID: <344149.c2371308287@nixpkgs.nixlore.dev>
In-Reply-To: <344149@nixpkgs.nixlore.dev>
References: <344149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344149#issuecomment-2371308287
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/traefik/traefik/commit/584144100524277829f26219baaab29a53b8134f can't be applied onto v3. That change was merged into v2 and then merged into v3 in https://github.com/traefik/traefik/commit/093989fc14f40fb54c0fe1221b363427f6129be7

which is a much larger merge as well.
