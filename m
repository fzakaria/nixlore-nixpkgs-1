From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-npm-deps: make overridable
Date: Fri, 27 Oct 2023 08:34:31 +0000
Message-ID: <263660.c1782520412@nixpkgs.nixlore.dev>
In-Reply-To: <263660@nixpkgs.nixlore.dev>
References: <263660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263660#issuecomment-1782520412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just curious, what change are you trying to undo? Do we need to revert something?

I am overriding pkgs.nix which changes the store path of the hook and through that triggers an electron rebuild.
