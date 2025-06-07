From: "Florz" <Florz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pretalx: nginx.enable causes error "HTTP 403: CSRF" on all login attempts under /<eventname>/login/
Date: Sat, 07 Jun 2025 16:36:36 +0000
Message-ID: <414776.c2952733492@nixpkgs.nixlore.dev>
In-Reply-To: <414776@nixpkgs.nixlore.dev>
References: <414776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414776#issuecomment-2952733492
X-GitHub-Login: Florz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If used via HTTP intentionally, it shoud be possible to allow these requests. Extending CSRF_TRUSTED_ORIGINS may be an option.
> 
> This variable is also configured to the value of `services.pretalx.settings.site.url` and not a configuration supported by Pretalx itself.
> 
> https://github.com/pretalx/pretalx/blob/f23056c3322bcef91f658b02229e510132846395/src/pretalx/settings.py#L155
> 
> https://github.com/pretalx/pretalx/blob/f23056c3322bcef91f658b02229e510132846395/src/pretalx/settings.py#L116
> 
> https://github.com/pretalx/pretalx/blob/f814ae6b4ea5dfe44d66f41793726930464dc616/src/pretalx/common/settings/config.py#L29-L32

That sounds interesting. How would I list multiple URLs? So far I have my primary domain and the event domain comes from the configuration done inside the pretalx interface.
