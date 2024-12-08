From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos-rebuild-ng: improve documentation
Date: Sun, 08 Dec 2024 21:16:34 +0000
Message-ID: <361750.c2526385934@nixpkgs.nixlore.dev>
In-Reply-To: <361750@nixpkgs.nixlore.dev>
References: <361750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361750#issuecomment-2526385934
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use the repl subcommand on the latest nixos-unstable but am getting this error:

Oh, I changed the filename because of some CI trying to validate the template file as a Nix file but forgot to update it in the `pyproject.toml`. Easy fix, just pushed it.

> There's also a minor thing that confused me for a minute when using the --ask-sudo-password option in combination with --target-host <host>: sometimes activation fails restarting some services for whatever reason, but then the error message still suggests I forgot to pass the --ask-sudo-password flag:

Good catch. We should only show this message if the user didn't provide a sudo password.
