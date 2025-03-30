From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchPkgConfigHook: init
Date: Sun, 30 Mar 2025 14:52:43 +0000
Message-ID: <394610.c2764597906@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610#issuecomment-2764597906
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d like to request you pick another licence, if possible; CC0 is not really designed for code, and has an explicit disclaimer against granting patent rights that has led to e.g. Fedora rejecting its use for software.

Changed to Unlicense

> I think it makes sense to just put the code for the tool in nixpkgs.

Should the files go into `pkgs/by-name/pa/patch-pc/` and the src changed to `./` or is there some other procedure for this?
