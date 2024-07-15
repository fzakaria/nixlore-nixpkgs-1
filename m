From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Mon, 15 Jul 2024 20:27:23 +0000
Message-ID: <326358.c2229341731@nixpkgs.nixlore.dev>
In-Reply-To: <326358@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#issuecomment-2229341731
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I love this! I can confirm it builds & runs perfectly on my dev system (x86_64-linux, Plasma 6, Wayland).

As the person who wrote the original expression the [previous PR](https://github.com/NixOS/nixpkgs/pull/324068#issuecomment-2228635457) was based on, I'd like to +1 going with this one, for the following reasons:

1) Not dependent on upstream's build process, which might be compromised or limit target platforms.
2) Allows both `nixpkgs` maintainers and individual users more freedom to inject/modify code to their heart's content, or even fork the entire upstream and point the Nix build process at it.
3) The only reason I wrote it that way is that I'm completely unfamiliar with the NPM build process & didn't have time to learn enough about it to troubleshoot the errors I was getting.

I'd be fine either way on the AppImage version of the package, but I really really want this build-from-source version to be merged. It also doesn't have the out-of-place 'integration' questions, and shows the icon version, AND is more hacking/patching-friendly. Much nicer integration! :)
