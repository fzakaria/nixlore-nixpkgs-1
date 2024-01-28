From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix clipboard issue
Date: Sun, 28 Jan 2024 00:52:59 +0000
Message-ID: <284202.c1913391566@nixpkgs.nixlore.dev>
In-Reply-To: <284202@nixpkgs.nixlore.dev>
References: <284202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284202#issuecomment-1913391566
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you already do this by just installing wl-clipboard system-wide? I believe its like this with micro on other distros too.

`wl-clipboard` is just a runtime dependency and it is useless in a system-wide installation. We should provide a standalone package that you just install and everything should work. Users won't have to navigate through the repository and spend hours of their lives debugging a problem.
