From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Wed, 07 Feb 2024 16:54:14 +0000
Message-ID: <274554.c1932476192@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-1932476192
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that Kdenlive uses some kind of heuristic (e.g. checking if theme name ends with `dark`, or parsing the GTK theme to discover the background and not knowing about `prefer-dark-theme` setting).

You will probably be best off asking its maintainers.
