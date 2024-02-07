From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: use UKI in docs
Date: Wed, 07 Feb 2024 14:37:09 +0000
Message-ID: <286717.c1932182913@nixpkgs.nixlore.dev>
In-Reply-To: <286717@nixpkgs.nixlore.dev>
References: <286717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286717#issuecomment-1932182913
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if it makes sense to keep the non-UKI example around as well?

I can imagine few appliance use-cases where one would not want to have a UKI. Especially since systemd is pushing hard towards UKIs per default. If you see a strong point for this, I'm not objecting to having both examples though.
