From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 15:12:52 +0000
Message-ID: <325037.c2217987949@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2217987949
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was initially to adopt and continue the one you have linked, I have decided to use upstream service by `@aanderse`'s request. If I understand correctly, we can override the service options provided by upstream .service file, so why not re-add the ones missing? It'd be faster (and imo more reasonable) to enforce our own security standarads in our own scope rather than pushing it to upstream where it's clearly not a concern.
