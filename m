From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.displayManager.defaultSession does not work with gdm when using hyprland or sway
Date: Tue, 20 Aug 2024 20:21:33 +0000
Message-ID: <334404.c2299696983@nixpkgs.nixlore.dev>
In-Reply-To: <334404@nixpkgs.nixlore.dev>
References: <334404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334404#issuecomment-2299696983
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me at least this happens immediately at reboot time. My hyprland packages are also system-wide and from the same nixpkgs (though I'm surprised differing mesa versions are a problem—so does GDM do something else than just exec the binary?). Moreover, Hyprland _does_ start, but so does GNOME.
