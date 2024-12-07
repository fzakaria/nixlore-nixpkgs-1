From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME does not support automatic brightness
Date: Sat, 07 Dec 2024 04:32:46 +0000
Message-ID: <360953.c2524866310@nixpkgs.nixlore.dev>
In-Reply-To: <360953@nixpkgs.nixlore.dev>
References: <360953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360953#issuecomment-2524866310
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to add `hardware.sensor.iio.enable = true;` in your NixOS config
