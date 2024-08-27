From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Tue, 27 Aug 2024 09:51:13 +0000
Message-ID: <337545.c2312067508@nixpkgs.nixlore.dev>
In-Reply-To: <337545@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#issuecomment-2312067508
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we set [`BOOTSNAP_READONLY`](https://github.com/shopify/bootsnap?tab=readme-ov-file#environment-variables) then? Or just disable bootsnap alltogether using `BOOTSNAP_DISABLE`.
