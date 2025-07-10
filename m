From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nagstamon: add missing dependency and add myself as maintainer
Date: Thu, 10 Jul 2025 10:04:11 +0000
Message-ID: <423811.c3056705019@nixpkgs.nixlore.dev>
In-Reply-To: <423811@nixpkgs.nixlore.dev>
References: <423811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423811#issuecomment-3056705019
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @acid-bong,

> ```
> ~/s/nixpkgs on  HEAD (395ff47)
> $ result/bin/nagstamon.py
> [Errno 2] No such file or directory: '/home/acid/.nagstamon/nagstamon.pid'
> qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
> qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
> 
> (python3.13:230319): GLib-GIO-ERROR **: 21:02:34.426: No GSettings schemas are installed on the system
> zsh: trace trap (core dumped)  result/bin/nagstamon.py
> ```

I still have the pipewire logs after my change but since it's not really troublesome, and alert sounds are still working, I didn't dig any further.
It's your other error about Gnome schemas that is really causing you problems! I remember I also had the same issue but I don't remember how I fixed it.

I think it was some links to create for gnome.

Something I found that could help you a bit: https://discourse.nixos.org/t/gnome-control-center-wont-start-gpaste-settings-schema-not-installed/7479/2
