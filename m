From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.legacy_470: compatible with kernel <= 6.12
Date: Thu, 09 Jan 2025 09:17:42 +0000
Message-ID: <357937.c2579549212@nixpkgs.nixlore.dev>
In-Reply-To: <357937@nixpkgs.nixlore.dev>
References: <357937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357937#issuecomment-2579549212
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently #370339 fixes this too.

Tested @Kiskae pr with nvidia kepler gpu and it works great with this patches. Since it also includes fixes for 390, I'm closing in favor of #370339.
