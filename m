From: "callyral" <callyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: No LADSPA plugins were found!
Date: Mon, 01 Jul 2024 19:02:16 +0000
Message-ID: <306410.c2200822724@nixpkgs.nixlore.dev>
In-Reply-To: <306410@nixpkgs.nixlore.dev>
References: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410#issuecomment-2200822724
X-GitHub-Login: callyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it probably needs extra files/packages, as just doing `appimage-run` (in `nix-shell -p appimage-run`) gives errors such as: `Fontconfig error: Cannot load default config file: No such file: (null)`

edit: I got it to run by unsetting QT_PLUGIN_PATH, but no fonts appear

Again, using the appimage would be more of a workaround to the problem rather than a solution
