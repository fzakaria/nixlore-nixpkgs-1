From: "nullenvk" <nullenvk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: freecad, medfile errors
Date: Wed, 10 Sep 2025 15:53:47 +0000
Message-ID: <287922.c3275565148@nixpkgs.nixlore.dev>
In-Reply-To: <287922@nixpkgs.nixlore.dev>
References: <287922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287922#issuecomment-3275565148
X-GitHub-Login: nullenvk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this issue is present again on latest medfile. Although most browsers can safely download the file, Nix itself receives 403 status upon trying to download it. Perhaps the website's protected against web scrapers?
