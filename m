From: "KawaiiKraken" <KawaiiKraken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas with nixos-rebuild --use-remote-sudo
Date: Fri, 25 Sep 2026 23:43:47 +0000
Message-ID: <275018.c5841163298@nixpkgs.nixlore.dev>
In-Reply-To: <275018@nixpkgs.nixlore.dev>
References: <275018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275018#issuecomment-5841163298
X-GitHub-Login: KawaiiKraken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was in fact wrong - i found the [docs](https://wiki.nixos.org/wiki/Nixos-rebuild#Internals) which also clarified that an extra command is necessary, namely `doas ./result/bin/switch-to-configuration switch` - this is in addition to the above example.
