From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl status reports system running "since" unix epochish (55 years ago)
Date: Thu, 17 Apr 2025 13:19:35 +0000
Message-ID: <394889.c2812878814@nixpkgs.nixlore.dev>
In-Reply-To: <394889@nixpkgs.nixlore.dev>
References: <394889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394889#issuecomment-2812878814
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce this on my Raspberry Pi 400.
```
Since: Wed 2024-08-28 16:50:48 CEST; 7 months 18 days ago
```
Although in my case NixOS is launched by https://github.com/pftf/RPi4, and the date and time here is the build date of the EFI firmware.
