From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multimonitor on wayland CRASHES (Nvidia/PRIME)
Date: Sat, 07 Feb 2026 12:07:05 +0000
Message-ID: <331013.c3864380200@nixpkgs.nixlore.dev>
In-Reply-To: <331013@nixpkgs.nixlore.dev>
References: <331013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331013#issuecomment-3864380200
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I opened this issue around the time when I had tried making a custom theme in nix, as in it would pull a bunch of files and put them in kde theme related directories, and by playing around with all of that, I was no longer able to run wayland, removing that fixed it, i might have had another wayland issue in the past, I cant recall too well, but this was the likely cause, and regardless it is fixed now.
