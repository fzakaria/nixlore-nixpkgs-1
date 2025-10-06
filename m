From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protoc-gen-grpc-java-bin: init at 1.70.0
Date: Mon, 06 Oct 2025 12:40:55 +0000
Message-ID: <382872.c3371440862@nixpkgs.nixlore.dev>
In-Reply-To: <382872@nixpkgs.nixlore.dev>
References: <382872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382872#issuecomment-3371440862
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @albin-mullvad, with `protoc-gen-grpc-java` already being in nixpkgs unstable is there any reason why it's not sufficient? It may need backporting to 25.05 (just labeled it so that bot does create a backport PR), but it has been available in `nix{pkgs,os}-unstbale` since mid-June
> 
> Hey @JarvisCraft! Sorry for the delayed answer, I haven't been working for a while. Thank you very much for the effort in adding `protoc-gen-grpc-java` to nixpkgs! We actually saw your PR and [started using it](https://github.com/mullvad/mullvadvpn-app/blob/93f0c56cbfa4d09f7d64c94d8dcd7b67ad7123ba/android/flake.nix#L102) mid-July as an alternative way for building the Mullvad VPN Android app.
> 
> However, we realized the upstream package doesn't work on macOS since the `autoPatchelfHook` only supports linux. We created [a temporary patch in our repository](https://github.com/mullvad/mullvadvpn-app/blob/93f0c56cbfa4d09f7d64c94d8dcd7b67ad7123ba/android/flake.nix#L34-L42). Since I'm just back to work I've now made an attempt at fixing it in #449117. Please have a look!

Glad to hear that it was useful for you! :heart:

Thanks for the darwin-fixing PR!
