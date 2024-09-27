From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Fri, 27 Sep 2024 19:40:34 +0000
Message-ID: <344586.r2334510550@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#pullrequestreview-2334510550
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hard no from me, sorry.

Our other webserver modules like `nginx` and `apache-httpd` don't have an `openFirewall` option either.

I get why this has been structured and implemented as is.
I just don't think this module needs even more options that simply repeat Caddyfile global options.  

And finally, this is missing `udp/443` for `http3` which is enabled by default.

Maybe the other `pkgs.caddy` maintainers see more need for this than me: @Br1ght0ne @techknowlogick
