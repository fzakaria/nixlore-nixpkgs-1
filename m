From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 16:34:29 +0000
Message-ID: <414776.c2952732174@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952732174
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't find a way to configure our domains http only in pretalx.
> 
> The module allows writing all config values, even if they're not documented, e.g.:
> 
> services.pretalx.settings.site.https = false;
> 
> I don't have experience with stacking reverse proxies like in your setup, so I can't give any guidance.

I don't see that option documented under https://docs.pretalx.org/administrator/configure/#the-site-section and unfortunately it does not prevent the error message when sending the login form.
