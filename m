From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless service fails to connect to Postgresql over IP after 2.10.1 update.
Date: Wed, 26 Jun 2024 17:28:26 +0000
Message-ID: <322596.c2192263001@nixpkgs.nixlore.dev>
In-Reply-To: <322596@nixpkgs.nixlore.dev>
References: <322596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322596#issuecomment-2192263001
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I fixed the original issue [this way](https://git.voronind.com/voronind/nixos/src/commit/5c24476609719582bff5742081852a5f96e9d648/container/Paper.nix#L67).
But now I can't login :0) I get `[2024-06-26 17:26:22,684] [WARNING] [django.request] Forbidden: /api/ui_settings/` in logs and this UI:
![image](https://github.com/NixOS/nixpkgs/assets/22127600/35414804-2d98-472c-acad-9ac634aaeaf8)
