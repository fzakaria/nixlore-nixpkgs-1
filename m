From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.6 -> 10.10.7
Date: Sun, 06 Apr 2025 17:10:40 +0000
Message-ID: <396414.c2781516427@nixpkgs.nixlore.dev>
In-Reply-To: <396414@nixpkgs.nixlore.dev>
References: <396414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396414#issuecomment-2781516427
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to confirm by reading the source code and the dotnet documentation, but I think that if unset in Jellyfin, the "KnownProxies" option defaults to the loopback address, so if you have a reverse proxy on the same machine, you're ok.

But if you export Jellyfin directly, and use and external reverse proxy, then Jellyfin will break with the 10.10.7 update.

> This was never a supported configuration

I'm not sure this matters in our case, this is a probable setup, and it's a breaking change
