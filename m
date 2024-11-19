From: "philon123" <philon123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql_17: init at 17.0
Date: Tue, 19 Nov 2024 11:38:03 +0000
Message-ID: <351253.c2485475088@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253#issuecomment-2485475088
X-GitHub-Login: philon123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wolfgangwalther I'm not sure where to write, hope this isn't too bad of a place. 


I noticed [your comment](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/sql/postgresql/ext/timescaledb.nix#L45) about TimescaleDB v2.17 dropping support for Postgres 13, and that blocking the upgrade of the package. I don't understand the details of this conflict, however I would like to keep my TimescaleDB and Postgres upgraded to the newest stable version, and was wondering when it will be possible? At the moment, the latest version in nixpkgs is 2.14.2, which was released on 2024-02-20 and is quite outdated. 


If there is anything I can do to support the update, I would be happy to try. If I could locally build 2.17.2 and somehow use that in my flake, I would also be glad but a link in the right direction would be amazing!
