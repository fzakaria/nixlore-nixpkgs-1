From: "Carl-Llewellyn" <Carl-Llewellyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus opens twice when opened from Firefox
Date: Sun, 24 May 2026 09:56:12 +0000
Message-ID: <409003.c4528025615@nixpkgs.nixlore.dev>
In-Reply-To: <409003@nixpkgs.nixlore.dev>
References: <409003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409003#issuecomment-4528025615
X-GitHub-Login: Carl-Llewellyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Carl-Llewellyn I don't have dolphin installed, so I cannot check. If you are sure that this is specific to Nautilus, please kindly consider adding nautilus to “affects” in https://bugs.debian.org/1121941 .

You've submitted it to Debian? 

The only parties involved here are:

Firefox 
Nautilus

This ticket is NixOS. It also happens to me on CachyOS. 

It's pretty easy to swap between dolphin and nautilus. I can't guarantee your problem is the same as mine. You'll need to provide the data for your case. 

If you look at my previous comments you can see how my best guess is the dbus issues with nautilus going stale.
