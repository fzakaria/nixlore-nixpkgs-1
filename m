From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 04 Jun 2024 21:20:21 +0000
Message-ID: <314440.c2148435161@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2148435161
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] When using `services.radicle.httpd`, set `node.alias = mkDefault cfg.httpd.nginx.serverName;`, according to [Radicle's seeder guide](https://docs.radicle.xyz/guides/seeder#creating-a-profile):  

> We recommend setting your alias to the domain name that points to your node’s host.
