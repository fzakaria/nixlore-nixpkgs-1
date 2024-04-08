From: "Fractal147" <Fractal147@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pwm-lpss` and `pwm-lpss-platform` kernel modules missing
Date: Mon, 08 Apr 2024 19:51:40 +0000
Message-ID: <293223.c2043531861@nixpkgs.nixlore.dev>
In-Reply-To: <293223@nixpkgs.nixlore.dev>
References: <293223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293223#issuecomment-2043531861
X-GitHub-Login: Fractal147
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was watching - can confirm pulling my kernel from unstable-nixos-small now includes pwm, pwm-crc, pwm-lpss etc in /proc/config.gz. More importantly - now the backlight brightness adjustment finally works on my T100HA!
