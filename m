From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wger
Date: Sun, 01 Dec 2024 10:32:43 +0000
Message-ID: <357565.c2509678069@nixpkgs.nixlore.dev>
In-Reply-To: <357565@nixpkgs.nixlore.dev>
References: <357565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357565#issuecomment-2509678069
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some really good progress.

Yeah I think they might need to change wger __main__.py to be more like the fabric project instead of using invoke Run to shell out to the invoke CLI? 🤔

And/or maybe propogated build dependencies or dependencies help. Usage across nixpkgs of invoke seems to be different across packages
