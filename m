From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krename - 'This program is not installed setuid root - "user" CIFS mounts not supported.'
Date: Thu, 14 Mar 2024 13:03:52 +0000
Message-ID: <295855.c1997414785@nixpkgs.nixlore.dev>
In-Reply-To: <295855@nixpkgs.nixlore.dev>
References: <295855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295855#issuecomment-1997414785
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I must admit, I'm not sure exactly how we can have kio from both kf5 and kf6 present with the proper suid wrappers and working for both cases and as I understand it there is work in progress to port krename to kf6/qt6 so presumably within the next couple of months, this will be fixed upstream.

As a workaround, I will suggest mounting via `/etc/fstab` - it's also nicer to have all mounting done declaratively rather than having to manually mount it in user mode.
