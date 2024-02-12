From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pook: 1.1.1 -> 1.3.0
Date: Mon, 12 Feb 2024 09:24:33 +0000
Message-ID: <276875.c1938301728@nixpkgs.nixlore.dev>
In-Reply-To: <276875@nixpkgs.nixlore.dev>
References: <276875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276875#issuecomment-1938301728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update removes the dependency on nose(1), so it makes the package python 3.12 ready and I am currently looking into making home-assistant 3.12 ready.

Edit: It seems that after this PR, at least the basic home-assistant package works with 3.12.
