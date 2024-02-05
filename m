From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: init at unstable-2024-02-03
Date: Mon, 05 Feb 2024 21:27:52 +0000
Message-ID: <286129.c1928125104@nixpkgs.nixlore.dev>
In-Reply-To: <286129@nixpkgs.nixlore.dev>
References: <286129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286129#issuecomment-1928125104
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to build and run for me, but I unfortunately I cant test it right at this moment as xdg-desktop-portal-wlr doesn't support org.freedesktop.portal.RemoteDesktop yet, will see if I can spin up gnome again tomorrow to give it a shot, but I have been able to test that i can connect to my phone and that seems to be working all fine.
> 
> Don't want to delay this pull as it's really needed just to finally have hydra caching of this package (rip laptops), but I think it would be worth looking into getting the other rustdesk crate features working in our builds in a future PR.

Tested connecting to a gnome 45 desktop on wayland from my phone and it works perfectly (unlike the old sciter version), great!
