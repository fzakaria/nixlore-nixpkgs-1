From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions are built questionably
Date: Sat, 16 Dec 2023 19:16:11 +0000
Message-ID: <274579.c1858910736@nixpkgs.nixlore.dev>
In-Reply-To: <274579@nixpkgs.nixlore.dev>
References: <274579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274579#issuecomment-1858910736
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure which exact information you need exposed then.

The patches themselves are mostly not compatible, and the process of patching is as straightforward as calling `overrideAttrs` on the extension. (We only have a bit of fluff around it to reduce boilerplate at scale, but you don't really need that for two or three extensions.)
