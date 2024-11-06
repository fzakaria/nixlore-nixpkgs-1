From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Wed, 06 Nov 2024 12:09:40 +0000
Message-ID: <351868.c2459583553@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2459583553
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it looks like the remaining failing packages are:

- openllm
- private-gpt
- python311Packages.awswrangler
- python311Packages.jupysql (#352864)
- python311Packages.langgraph
- python311Packages.private-gpt
- python311Packages.python-mapnik
- python311Packages.rio-tiler
- python311Packages.rioxarray
- python311Packages.txtai
- python312Packages.awswrangler
- python312Packages.jupysql (#352864)
- python312Packages.langgraph
- python312Packages.private-gpt
- python312Packages.python-mapnik
- python312Packages.rio-tiler
- python312Packages.rioxarray
- python312Packages.txtai
- quickgui
- quickgui.debug
- quickgui.pubcache
- t-rex

I believe the langgraph ones are being worked on by someone else.
