From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lrcget
Date: Fri, 07 Jun 2024 19:10:38 +0000
Message-ID: <312996.c2155376271@nixpkgs.nixlore.dev>
In-Reply-To: <312996@nixpkgs.nixlore.dev>
References: <312996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312996#issuecomment-2155376271
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried packaging it , the following works (its gets installed properly) but when you run it it gets the error "failled to create framebuffer" or something along those lines. I think im missing some library

this happens bc you probably have an Nvidia card, this can be fixed by setting the `WEBKIT_DISABLE_DMABUF_RENDERER=1` as an environment var or by set `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment var. refer to: https://github.com/NixOS/nixpkgs/issues/212064#issuecomment-1400202079
