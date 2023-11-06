From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Mon, 06 Nov 2023 14:46:47 +0000
Message-ID: <261103.c1794994738@nixpkgs.nixlore.dev>
In-Reply-To: <261103@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#issuecomment-1794994738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is `gnumake` not already being pulled?
> 
> For me it wasn't pulled, I got the error at the first LunarVim start when Lazy.vim begins downloading the plugins, after adding it to my system pkgs it worked as expected.

Hm, this is really weird. I don't have `make` in my global path, and it works just fine from LunarVim.
