From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 20.1.1.720 -> 22.1std.2.922
Date: Tue, 02 Jan 2024 19:28:16 +0000
Message-ID: <277610.c1874452583@nixpkgs.nixlore.dev>
In-Reply-To: <277610@nixpkgs.nixlore.dev>
References: <277610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277610#issuecomment-1874452583
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is quartus itself (not nixpkgs wrappers) that set LD_LIBRARY_PATH, so it might require patching to fix.

Can xdg.portal.xdgOpenUsePortal be of help here (on NixOS at least)?
