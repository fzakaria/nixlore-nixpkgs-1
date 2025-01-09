From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 21:19:35 +0000
Message-ID: <372216.c2581266678@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581266678
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the main error:

> `'/etc/dconf/db/nix/store/h2ry75cvpm3alp485lcis72j58vrw8wb-dconf-db', specified in dconf profile`

I've now checked `/etc/dconf/profile/user` which contains the following:

```
user-db:user
file-db:/nix/store/h2ry75cvpm3alp485lcis72j58vrw8wb-dconf-db
file-db:/nix/store/30xg1naa9fy82241nzlhjspkkxld2zi2-dconf-db
```
