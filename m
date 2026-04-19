From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak cannot find system fonts
Date: Sun, 19 Apr 2026 10:54:11 +0000
Message-ID: <345517.c4275746922@nixpkgs.nixlore.dev>
In-Reply-To: <345517@nixpkgs.nixlore.dev>
References: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517#issuecomment-4275746922
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! `rm -fr ~/.var/app/*/cache/fontconfig` solved [the problem](https://github.com/flathub/com.heroicgameslauncher.hgl/issues/277) for me.

Correction: This solved the issue on the next run of the app, but after a reboot the problem appears again.  This time `rm -fr ~/.var/app/*/cache/fontconfig` does not work around the problem.  (Shut down the app, `rm -fr ...`, start the app, it still has missing text as described in https://github.com/flathub/com.heroicgameslauncher.hgl/issues/277.)
