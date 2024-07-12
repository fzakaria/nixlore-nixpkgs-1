From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: maintainer update
Date: Fri, 12 Jul 2024 10:58:26 +0000
Message-ID: <326329.c2225330047@nixpkgs.nixlore.dev>
In-Reply-To: <326329@nixpkgs.nixlore.dev>
References: <326329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326329#issuecomment-2225330047
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be better to separately package houdini and houdini-unwrapped in pkgs/by-name, though

I'm not sure if that's useful, as houdini-unwrapped is only ever needed by the main wrapping package.
but anyway it sounds like a topic for another PR
