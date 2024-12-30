From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka: 32.1.0 -> 32.2.1
Date: Mon, 30 Dec 2024 21:29:22 +0000
Message-ID: <365044.c2565934959@nixpkgs.nixlore.dev>
In-Reply-To: <365044@nixpkgs.nixlore.dev>
References: <365044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365044#issuecomment-2565934959
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lunik1 did you notice any changes in the build time or memory usage after this update? I used to build 3 iosevka packages in parallel with NIX_BUILD_CORES=32, and now I barely have enough RAM to build 1 package at a time. But I'm not sure why - I don't see any obvious change that might have caused this :)
