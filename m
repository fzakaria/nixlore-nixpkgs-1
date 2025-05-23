From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `finalAttrs` pattern on a subset of packages
Date: Fri, 23 May 2025 19:57:26 +0000
Message-ID: <410016.c2905669152@nixpkgs.nixlore.dev>
In-Reply-To: <410016@nixpkgs.nixlore.dev>
References: <410016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410016#issuecomment-2905669152
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There must be one commit per package so that the CI can build the package on Github.
> 
> We don't have to, the author is probably aiming for 0 rebuilds.

Rather to avoid PR spam and these are packages I am working on. If anyone wants to make sure everything still builds, we could trigger Ofborg manually.
