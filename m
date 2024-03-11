From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lua51Packages.nfd` is broken
Date: Mon, 11 Mar 2024 16:53:37 +0000
Message-ID: <295022.c1988946054@nixpkgs.nixlore.dev>
In-Reply-To: <295022@nixpkgs.nixlore.dev>
References: <295022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295022#issuecomment-1988946054
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

congratulations, you have independently demonstrated the pitfalls of nested `with`.  not knowing everything under `luaPackages`, i misinterpreted the expression.
