From: "shaver" <shaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less error on default configuration if missing vim on path
Date: Fri, 06 Sep 2024 18:42:54 +0000
Message-ID: <319128.c2334624794@nixpkgs.nixlore.dev>
In-Reply-To: <319128@nixpkgs.nixlore.dev>
References: <319128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2334624794
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you set `LESSOPEN` such that `lesspipe` uses `nvimpager`? I think we still want `lesspipe`'s other behaviours, so I'm not sure how to wedge in `nvimpager` from a module. Do you mean that you set `LESSCOLORIZER` to `nvimpager`?
