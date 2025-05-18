From: "doa-deathonarrival" <doa-deathonarrival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-astronaut: module QtMultimedia is not installed
Date: Sun, 18 May 2025 07:56:57 +0000
Message-ID: <390251.c2888839902@nixpkgs.nixlore.dev>
In-Reply-To: <390251@nixpkgs.nixlore.dev>
References: <390251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390251#issuecomment-2888839902
X-GitHub-Login: doa-deathonarrival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone having build issue with qt version mismatches, or **for those who enabled sddm through services.displayManager.sddm.enable**:
You need to explicitly use the qt6 sddm version by adding services.displayManager.sddm.package = pkgs.kdePackages.sddm; to your config. And make sure to do all the previous steps described in the thread as well.

Thanks a lot for instructions yall btw.
