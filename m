From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfig: lines not visible while drawing them
Date: Sat, 23 Dec 2023 09:06:09 +0000
Message-ID: <276241.c1868247647@nixpkgs.nixlore.dev>
In-Reply-To: <276241@nixpkgs.nixlore.dev>
References: <276241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276241#issuecomment-1868247647
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely a problem in `XWayland` as, after switching to an `X11` session, `xfig` behaves normally.
