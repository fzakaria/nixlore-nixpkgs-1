From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Mon, 27 Nov 2023 15:46:38 +0000
Message-ID: <269790.c1828090825@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1828090825
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, that already helps to find when/where exactly this broke for you.

I have another question: do you use a normal GNOME desktop (i.e. services.xserver.desktopManager.gnome.enable) or any customizations / different setup that might interfere with spotify? I'd try to reproduce it in a VM soonish (since I'm still on 23.05).
