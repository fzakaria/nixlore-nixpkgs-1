From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: add support for kwin_wayland
Date: Fri, 15 Mar 2024 19:45:34 +0000
Message-ID: <295839.c2000348056@nixpkgs.nixlore.dev>
In-Reply-To: <295839@nixpkgs.nixlore.dev>
References: <295839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295839#issuecomment-2000348056
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't done any measurements myself, but I haven't seen any problems either and I have been using kwin with sddm since plasma6 hit unstable.

what i mean is,  when using the weston setup it took about ~3s and i was dropped to tty inbetween (so saw the logs from startup again), switch now is maybe 1-2s and i just have a short time a black screen until the black / white plasma loading screen appears, and that feels kind of "more correct"
