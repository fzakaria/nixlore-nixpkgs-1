From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf
Date: Thu, 22 Aug 2024 09:20:24 +0000
Message-ID: <336490.c2304185516@nixpkgs.nixlore.dev>
In-Reply-To: <336490@nixpkgs.nixlore.dev>
References: <336490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336490#issuecomment-2304185516
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused because the package is applying the same patches introduced in #336204 that are also found in upstream. Also, see #336304.
