From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry-server: added module
Date: Sun, 06 Oct 2024 13:49:00 +0000
Message-ID: <327137.c2395447513@nixpkgs.nixlore.dev>
In-Reply-To: <327137@nixpkgs.nixlore.dev>
References: <327137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327137#issuecomment-2395447513
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to add yourself as a maintainer of this NixOS module :D

Just [create your maintainer entry](https://github.com/NixOS/nixpkgs/tree/f54ce7e10e365b269d9d9f9b9d767c3de89ef622/maintainers#how-to-become-a-maintainer) and add the following snippet to the beginning or the end of this module:
```nix
meta.maintainers = with lib.maintainers; [ <maintainer-attribute-name ];
```
