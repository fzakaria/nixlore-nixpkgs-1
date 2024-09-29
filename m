From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix missing Gnome launcher icon
Date: Sun, 29 Sep 2024 06:58:09 +0000
Message-ID: <345187.r2335712795@nixpkgs.nixlore.dev>
In-Reply-To: <345187@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187#pullrequestreview-2335712795
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not too familiar with GNOME et al, didn't know this was a requirement.

Just curious, do you know why we don't set +x in `copyDesktopItems`?

https://github.com/NixOS/nixpkgs/blob/419cd530a49a24ab704bf532eca955f93088ebf3/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L39

Reviewed-by: nevivurn <nevivurn@users.noreply.github.com>
