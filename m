From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make update script shebangs independent of the current working directory
Date: Mon, 21 Jul 2025 09:36:44 +0000
Message-ID: <425551.c3095925588@nixpkgs.nixlore.dev>
In-Reply-To: <425551@nixpkgs.nixlore.dev>
References: <425551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425551#issuecomment-3095925588
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also why are we even using `NIX_PATH` / the lookup path in the first place?
