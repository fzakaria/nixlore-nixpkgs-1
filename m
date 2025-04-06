From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 06 Apr 2025 06:38:55 +0000
Message-ID: <287923.c2781258871@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2781258871
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gendeepINI` doesn't need type annotations, as `mkKeyValue` is a standard attribute and should be documented elsewhere, similarly with `toINI`, especially given that the `gendeepINI` function has no public API.

I cant figure out how to reply under the msg you posted below this, but to clarify
I have seen your requested changes, locally I have made and tested these changes, I intend to push that change along with the fix posted by gerg.
only reason I didnt sooner is that i wasnt confident on how to fix the issue gerg suggested a fix for, I asked about it else where then got caught up in other stuff.

once that change is made I'm very unlikely to make big changes to the module anymore, fixes etc of course but at this point this is the state of the module that I want to be in nixpkgs already, any more changes can be new PR's
declaritive config is working, the service is reliable and consistent with applied settings and I havent encounted any major issues while using it for months now.
