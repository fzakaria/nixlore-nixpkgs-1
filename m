From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add options for registering services
Date: Mon, 06 May 2024 17:57:42 +0000
Message-ID: <309084.c2096605743@nixpkgs.nixlore.dev>
In-Reply-To: <309084@nixpkgs.nixlore.dev>
References: <309084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309084#issuecomment-2096605743
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about making this more generic?

There is nothing special about the `service`/`services` config option upstream, so why not make it a single option, a variant of `cfg.extraConfig`, that's placed in `/etc/consul.d/`, but will not trigger a service restart on change?
