From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdrpp does not start under Wayland
Date: Mon, 16 Sep 2024 17:15:47 +0000
Message-ID: <340299.c2353481656@nixpkgs.nixlore.dev>
In-Reply-To: <340299@nixpkgs.nixlore.dev>
References: <340299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340299#issuecomment-2353481656
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same error when attempting to run `sdrpp` on GNOME with wayland from `24.05`. When I used the version of `sdrpp` from `nixos-unstable` this resolved the problem (even though my GNOME, wayland, etc is still running the `24.05` versions).
