From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 20:34:47 +0000
Message-ID: <293312.c1979592129@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1979592129
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 

> Can't we remove mainline only and keep EA that is fetched from another repo? If it starts failing to compile at some point and there is no new upstream, then remove it.

My main issue with it is that the name itself is confusing: it should have been called `pineapple-ea` or something. Calling it `yuzu-early-access` does look like the upstream is still `yuzu` itself.

This is also why I think we need to wait until the situation stabilises: it may as well that pineappleEA becomes the new upstream, but I think this is still too soon to say.
