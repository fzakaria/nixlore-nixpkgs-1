From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Fri, 31 May 2024 13:24:33 +0000
Message-ID: <314404.c2142161148@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2142161148
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this in favor of #315851.
It looks like we can use `nodejs.libv8` for all the zone where we currently use `v8`.
