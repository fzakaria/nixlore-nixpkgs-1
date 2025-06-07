From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 15:58:42 +0000
Message-ID: <414776.c2952703894@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952703894
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure I could do that as well. But isn't your nginx config broken anyway? I didn't find a way to configure our domains http only in pretalx. So accessing it through your nginx would always trigger the error, I assume. (untested)
