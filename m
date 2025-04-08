From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: 25.3.2 -> 25.4.8
Date: Tue, 08 Apr 2025 15:23:35 +0000
Message-ID: <397092.c2786822616@nixpkgs.nixlore.dev>
In-Reply-To: <397092@nixpkgs.nixlore.dev>
References: <397092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397092#issuecomment-2786822616
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we add `resvg` as an optional dep (for the updated SVG previewer) in the wrapped Yazi package here?
> 
> https://github.com/NixOS/nixpkgs/blob/c4b98bfe1384f18dbc5660e71218b99c636c00b1/pkgs/by-name/ya/yazi/package.nix#L8-L19
> 
> Listed under "Packaging" in Yazi's release notes.
> 
> > SVG preview backend switched from ImageMagick to [resvg](https://github.com/linebender/resvg) and implemented as a new svg previewer. [sxyazi/yazi#2533](https://github.com/sxyazi/yazi/pull/2533), [sxyazi/yazi#2581](https://github.com/sxyazi/yazi/pull/2581)
> 
> The [related pull request](https://github.com/sxyazi/yazi/pull/2581) states:
> 
> > After this PR, Yazi will use resvg instead of ImageMagick as the SVG previewer, which is a new optional dependency.

Ah, good catch. Want to  create a follow up PR ?
