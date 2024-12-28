From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 28 Dec 2024 17:54:34 +0000
Message-ID: <368427.c2564390706@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2564390706
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help! This is the first time I've attempted to package an application so I appreciate it. I tested this by opening the application, installing the YouTube source and playing a video. I copied the runtime dependencies from [here](https://gitlab.futo.org/videostreaming/Grayjay.Desktop#nixos-config), but I'm not sure if all of those are necessary. Especially since the updater is something that I intentionally left broken. I should also give credit to @Electrostasy whose [nix file](https://github.com/NixOS/nixpkgs/issues/366543#issuecomment-2559966100) I built off of.
