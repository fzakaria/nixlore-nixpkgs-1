From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Mon, 25 Nov 2024 23:20:32 +0000
Message-ID: <357152.c2499232698@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2499232698
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating [my flake.lock](https://github.com/JuxGD/nixconfig/blob/b8722417e14659ce305e632a5b58b9a60f3d88a3/flake.lock), and upgrading to Linux 6.11 with realtime enabled (couldn't do 6.12, [broken with NVIDIA apparently](https://hachyderm.io/@Kiskae/113546064759498643)), I was able to log into Plasma 6 without any issues. OBS for example works fine as far as I can tell

I guess it means whatever was broken is now fixed, so I'll close this. Please reopen if it needs it. Thanks for the help everyone!
