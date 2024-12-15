From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Sun, 15 Dec 2024 19:40:54 +0000
Message-ID: <359126.r2504669939@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#pullrequestreview-2504669939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

meta and desktopItem first, then later the pkg - this is an odd structure compared to all other packages in nixpkgs.

I strongly suggest you order the package the same way as other packages - this makes it much easier to read for others, who are very used to it.

Also, you need meta inside pkg, to access version.
