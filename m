From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf
Date: Thu, 22 Aug 2024 19:35:33 +0000
Message-ID: <336490.c2305491896@nixpkgs.nixlore.dev>
In-Reply-To: <336490@nixpkgs.nixlore.dev>
References: <336490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336490#issuecomment-2305491896
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is caused because the package is applying the same patches introduced in #336204 that are also found in upstream. Also, see #336304.

Thanks for the pull request!
Just curious, can we apply this pull request with Override / OverrideAttrs before it merge in this case?
The package is a little bit complicated for me to do it because it is split into multiple file . I would appreciate if someone can guide us through it and help us learn more about nix language. Thanks!
