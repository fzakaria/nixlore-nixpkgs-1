From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.silero-vad on aarch64-linux
Date: Mon, 28 Apr 2025 16:06:24 +0000
Message-ID: <393505.c2835760806@nixpkgs.nixlore.dev>
In-Reply-To: <393505@nixpkgs.nixlore.dev>
References: <393505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393505#issuecomment-2835760806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, this is the reason the build is marked broken on aarch64-linux. We would need to find out why it breaks that way.

It is expected that cpuinfo fails, as that feature does not exist on aarch64-linux.

You can circumvent the dependency by disabling vad.
