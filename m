From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papermc: provide multiple versions
Date: Mon, 26 Feb 2024 09:23:45 +0000
Message-ID: <276292.c1963659648@nixpkgs.nixlore.dev>
In-Reply-To: <276292@nixpkgs.nixlore.dev>
References: <276292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276292#issuecomment-1963659648
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the following:
* rebased on master
* implemented the changes requested by @SuperSandro2000
* added a `update.py` script that uses `https://api.papermc.io/v2/projects/paper` to get information about new versions (thank you @nonchris for massively cleaning up the script I wrote!)
