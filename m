From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.9.0 -> 0.10.0
Date: Fri, 23 Feb 2024 11:15:07 +0000
Message-ID: <290627.c1961143927@nixpkgs.nixlore.dev>
In-Reply-To: <290627@nixpkgs.nixlore.dev>
References: <290627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290627#issuecomment-1961143927
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `substituteInPlace src/functions.vala --replace /usr/local/etc $out/etc` as for the rest I think it was already the case. I am unclear about gvfs but as the package works for me, I am not inclined to look further
