From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable intel graphics on NixOS 24.11 Plasma 6
Date: Tue, 03 Dec 2024 11:23:44 +0000
Message-ID: <361067.c2514275388@nixpkgs.nixlore.dev>
In-Reply-To: <361067@nixpkgs.nixlore.dev>
References: <361067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361067#issuecomment-2514275388
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, when playing osu-lazer, the screen glitches on that screen, which makes me think it's a graphics driver issue.

For that one, I tested it and came back and it was fixed suprisingly. The only thing I remember that changed was using `common-cpu-intel` from `nixos-hardware`, adding intel-media-driver, `intel-media-sdk` to `hardware.graphics.extraPackages`, and updating flake.

Now that I've solved the above issue, We are now only having issue(a qt bug) with plasma 6. Perhaps we could change the title. Thanks for your help.
