From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 16 Feb 2024 15:59:13 +0000
Message-ID: <281905.c1948727463@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1948727463
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can do it with my Darwin cleanup. I use wine-staging in another derivation and need to add the msync patch. The lack of `overrideAttrs` is a bit painful. I’ll try to get something out next week regardless of the status of the `overrideSDK` changes.
