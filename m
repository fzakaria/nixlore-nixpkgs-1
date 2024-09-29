From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: fix missing Gnome launcher icon
Date: Sun, 29 Sep 2024 10:46:00 +0000
Message-ID: <345187.c2381307372@nixpkgs.nixlore.dev>
In-Reply-To: <345187@nixpkgs.nixlore.dev>
References: <345187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345187#issuecomment-2381307372
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too familiar with GNOME et al, didn't know this was a requirement.
> 
> Just curious, do you know why we don't set +x in `copyDesktopItems`?
> 
> https://github.com/NixOS/nixpkgs/blob/419cd530a49a24ab704bf532eca955f93088ebf3/pkgs/build-support/setup-hooks/copy-desktop-items.sh#L39

Honestly, I have no idea; I'm not particularly familiar with how this should work either. I just know (a) the .desktop file for the Firefox package is marked as executable and appears in the Gnome launcher as expected, and (b) this change does make the GnuCash icon appear as expected.
