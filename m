From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 27 Aug 2024 10:02:57 +0000
Message-ID: <337545.c2312094515@nixpkgs.nixlore.dev>
In-Reply-To: <337545@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#issuecomment-2312094515
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we set [`BOOTSNAP_READONLY`](https://github.com/shopify/bootsnap?tab=readme-ov-file#environment-variables) then? Or just disable bootsnap alltogether using `BOOTSNAP_DISABLE`.

Moved to `/var/cache/mastodon/precompile`
