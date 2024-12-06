From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wger
Date: Fri, 06 Dec 2024 21:52:20 +0000
Message-ID: <357565.c2524240562@nixpkgs.nixlore.dev>
In-Reply-To: <357565@nixpkgs.nixlore.dev>
References: <357565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357565#issuecomment-2524240562
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been playing around with it here https://git.fricloud.dk/fricloud/server-configs/src/branch/main/machines/gerd/services/wger

There is the package, and module for using it. But it's still semi-jank, and not really good enough quality to upstream.
The biggest issue is that when running it in not DEBUG mode, serving static/media doesn't work without nginx.

As well as setting up the settings correctly is also a big hack, but it seems like most Django packages are doing the same.
