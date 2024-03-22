From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.clustershell: normalize pname
Date: Fri, 22 Mar 2024 15:38:10 +0000
Message-ID: <296000.c2015362563@nixpkgs.nixlore.dev>
In-Reply-To: <296000@nixpkgs.nixlore.dev>
References: <296000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296000#issuecomment-2015362563
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does but I don't think we have good mechanisms to counter that. So for people that need stable names, they should install packages via attributes, which is also better for other reasons.

even if you install via attributes, updating is still done via derivation names.
