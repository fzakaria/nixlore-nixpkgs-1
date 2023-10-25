From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.34.1-> 6.36.0
Date: Wed, 25 Oct 2023 12:49:16 +0000
Message-ID: <263333.c1779204250@nixpkgs.nixlore.dev>
In-Reply-To: <263333@nixpkgs.nixlore.dev>
References: <263333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263333#issuecomment-1779204250
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a slightly unrelated note. Signal desktop does not use wayland for me even though  the `NIXOS_OZONE_WL`  is set. It might be because of `--ozone-platform-hint=auto`.  Can adding `--enable-features=UseOzonePlatform --ozone-platform=wayland` be a viable solution ?
