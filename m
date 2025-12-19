From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Fri, 19 Dec 2025 07:12:36 +0000
Message-ID: <381814.c3673874587@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-3673874587
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone has the problem above, I did the correct command in:

`nixos-rebuild --flake './src/media#server' --target-host systemuser@192.168.1.151 --sudo --ask-sudo-password boot`

The problem is you need to be running this from nixos 25.11.
