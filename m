From: "Lunaphied" <Lunaphied@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Steam with `programs.steam.enable` now fails due to path collision in `environment.systemPackages`
Date: Tue, 27 Aug 2024 21:14:36 +0000
Message-ID: <337768.c2313592300@nixpkgs.nixlore.dev>
In-Reply-To: <337768@nixpkgs.nixlore.dev>
References: <337768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337768#issuecomment-2313592300
X-GitHub-Login: Lunaphied
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't intended to enable the udev rules, it's intended to add programs with udev rules into the system path if they aren't in it by default
