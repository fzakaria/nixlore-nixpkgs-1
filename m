From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/starship: doesn't put binary in PATH
Date: Mon, 10 Feb 2025 11:05:59 +0000
Message-ID: <380540.c2647657138@nixpkgs.nixlore.dev>
In-Reply-To: <380540@nixpkgs.nixlore.dev>
References: <380540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380540#issuecomment-2647657138
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of those commands are related to configuration, which should be done declaratively through `programs.starship.settings` and `programs.starship.presets` instead. Other commands are only meant to be used from `bashrc` for example. IMO the only ones which are potentially useful to run manually are `bug-report`, `explain` and `timings`.
