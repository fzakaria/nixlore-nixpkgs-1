From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: disable LTO
Date: Thu, 10 Jul 2025 10:33:48 +0000
Message-ID: <422814.c3056842290@nixpkgs.nixlore.dev>
In-Reply-To: <422814@nixpkgs.nixlore.dev>
References: <422814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422814#issuecomment-3056842290
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the crashing issue with Floorp on AMD CPU + AMD GPU + GNOME yesterday. The application would crash shortly after starting a YT video. (This organically happened to me multiple times while just trying out Floorp)

This build here made it go away. I can't comment on performance / FF 128 ESR though.
