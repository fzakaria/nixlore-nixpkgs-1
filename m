From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 15 Mar 2025 16:21:58 +0000
Message-ID: <388463.c2726765534@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2726765534
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko hi, I just pushed a nix -> dovecot conf parser & was wondering what your thoughts are... is this a good idea & should I continue by adding this functionality alongside the existing configuration method? or do you think a system with predefined options is better?

I was thinking about setting a bunch of `mkDefault`s under `config.services.dovecot.settings` to provide some kind of baseline and then maybe keeping a handful of module options around that we can then also use to set values in `config.services.dovecot.settings`... after all, the config is now just a Nix attrs

haven't really looked into all the changes to the dovecot config format tbh... we could just use this parser for 2.4+ and keep the current version around for 2.3 and below, that way we don't need to update it :P

lmk what you think ^^
