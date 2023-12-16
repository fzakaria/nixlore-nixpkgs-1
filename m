From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Constant Moonraker warnings
Date: Sat, 16 Dec 2023 21:01:50 +0000
Message-ID: <273678.c1858929584@nixpkgs.nixlore.dev>
In-Reply-To: <273678@nixpkgs.nixlore.dev>
References: <273678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273678#issuecomment-1858929584
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened two PRs. One that bumps the moonraker package to include a commit that has the option `file_manager.check_klipper_config_path`, which can be set false.

And another one, that sets this to false, if NixOS manages the klipper configuration.
