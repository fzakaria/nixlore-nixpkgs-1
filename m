From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Rename extraOptions to settings
Date: Fri, 26 Jan 2024 11:45:42 +0000
Message-ID: <283972.r1845612274@nixpkgs.nixlore.dev>
In-Reply-To: <283972@nixpkgs.nixlore.dev>
References: <283972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283972#pullrequestreview-1845612274
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should have a
```nix
(mkRenamedOptionModule ["services" "nextcloud" "extraOptions" ] [ "services" "nextcloud" "settings" ])
```
