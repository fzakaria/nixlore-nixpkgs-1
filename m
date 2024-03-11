From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Mon, 11 Mar 2024 09:50:10 +0000
Message-ID: <291868.c1988007744@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1988007744
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More like in the documentation of networking.networkmanager.ensureProfiles.profiles.<name>.ipv4, right?

`networking.networkmanager.ensureProfiles.profiles.<name>.ipv4` doesn't have any explicit documentation since it's not really defined, `networking.networkmanager.ensureProfiles.profiles` just expects a attr-set of `ini.type`.

But I think we can close this issue for now since your problem is resolved?
