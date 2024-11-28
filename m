From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/komga: introduce 'settings' option
Date: Thu, 28 Nov 2024 23:51:45 +0000
Message-ID: <345594.c2506860928@nixpkgs.nixlore.dev>
In-Reply-To: <345594@nixpkgs.nixlore.dev>
References: <345594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345594#issuecomment-2506860928
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > options i tested all seemed to work fine, only thing i ran into is setting komga.settings.server.port gave me a trace telling me i was still using komga.port
> 
> Yup, that's the goal of introducing an RFC-42-style `settings` option.

mind linking the rfc? had trouble finding it on my mobile lol

wouldn't it be better to use an assert to explain the change? though when is that removed etc I'm not sure
