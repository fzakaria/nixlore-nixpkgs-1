From: "altsalt" <altsalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver: password initialization failed
Date: Wed, 04 Jun 2025 06:26:09 +0000
Message-ID: <402969.c2938748965@nixpkgs.nixlore.dev>
In-Reply-To: <402969@nixpkgs.nixlore.dev>
References: <402969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402969#issuecomment-2938748965
X-GitHub-Login: altsalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd enabled xscreensaver with home-manager via `services.xscreensaver.enable = true;`

If I understand correctly, adding the following line to my system-wide config should fix the problem?

`security.pam.services.xscreensaver.enable = true;`
