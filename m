From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 07:37:30 +0000
Message-ID: <340633.c2337355691@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2337355691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: If any one or two games require this, then they should use the override options. We need to stop that the steam fhs is a trash pile for all libraries anyone can ever need. 

Then https://github.com/NixOS/nixpkgs/issues/39976 and I think the required daemon for gconf is gone for years, so it doesn't even work. (Can't find the comment though)
