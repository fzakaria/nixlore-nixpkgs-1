From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 21:33:39 +0000
Message-ID: <414776.c2953111981@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2953111981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using proxy_protocol from the first proxy to the nginx? I think that should be working as that is very similar to the setup we use for datenspuren.
