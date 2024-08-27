From: "Lunaphied" <Lunaphied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Steam with `programs.steam.enable` now fails due to path collision in `environment.systemPackages`
Date: Tue, 27 Aug 2024 20:08:14 +0000
Message-ID: <337768.c2313413889@nixpkgs.nixlore.dev>
In-Reply-To: <337768@nixpkgs.nixlore.dev>
References: <337768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337768#issuecomment-2313413889
X-GitHub-Login: Lunaphied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just a convenience to add packages that have udev definitions to the environment. It's not a precondition of anything working. I just got caught out by this unexpected result. I'm still not entirely sure why this is causing a dangling symlink to be added, shouldn't that not have a `steam` symlink or just be the original package?
