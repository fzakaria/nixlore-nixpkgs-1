From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] emacs28-macport: incorporate security patches
Date: Wed, 27 Mar 2024 11:52:11 +0000
Message-ID: <299470.c2022584262@nixpkgs.nixlore.dev>
In-Reply-To: <299470@nixpkgs.nixlore.dev>
References: <299470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299470#issuecomment-2022584262
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin this broke evaluation:
https://gist.githubusercontent.com/GrahamcOfBorg/bf755c415b8e31d8190438b4c8801b6c/raw/d2c1fdc711016ec243ec8f2d1dc1cb64ca6e8fc6/Output%2520path%2520comparison

because this is missing:
https://github.com/NixOS/nixpkgs/commit/a22eb1a5f88039c04584f5cbd3ec10584a524ec0
