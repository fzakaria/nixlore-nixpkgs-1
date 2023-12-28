From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.timeout does not work with systemd-boot
Date: Thu, 28 Dec 2023 20:43:52 +0000
Message-ID: <266147.c1871478010@nixpkgs.nixlore.dev>
In-Reply-To: <266147@nixpkgs.nixlore.dev>
References: <266147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266147#issuecomment-1871478010
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting out `boot.loader.timeout` doesn't change the behavior, timeout still does not come into effect. Currently on almost-latest unstable.
