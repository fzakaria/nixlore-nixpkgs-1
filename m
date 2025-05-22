From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: tidy up the boot menu
Date: Thu, 22 May 2025 15:58:25 +0000
Message-ID: <406421.c2901769763@nixpkgs.nixlore.dev>
In-Reply-To: <406421@nixpkgs.nixlore.dev>
References: <406421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406421#issuecomment-2901769763
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of topic for this: anyone knows how to configure the font size and configure the font style?
> 
> small font is making my head hurt :P

boot.loader.limine.style.graphicalTerminal.font allows changing (supported) font settings

Font family can't be changed, because it's not implemented upstream.
