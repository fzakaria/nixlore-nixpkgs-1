From: "Lunaphied" <Lunaphied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Steam with `programs.steam.enable` now fails due to path collision in `environment.systemPackages`
Date: Tue, 27 Aug 2024 19:51:55 +0000
Message-ID: <337768.c2313386440@nixpkgs.nixlore.dev>
In-Reply-To: <337768@nixpkgs.nixlore.dev>
References: <337768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337768#issuecomment-2313386440
X-GitHub-Login: Lunaphied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like adding `config.services.udev.packages` to `environment.systemPackages` causes this particular breakage
