From: "urocylus" <urocylus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client not staying logged in
Date: Sun, 03 Mar 2024 16:32:02 +0000
Message-ID: <293019.c1975223562@nixpkgs.nixlore.dev>
In-Reply-To: <293019@nixpkgs.nixlore.dev>
References: <293019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293019#issuecomment-1975223562
X-GitHub-Login: urocylus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awesome, i was using gnome-keyring wrong and just adding `services.gnome.gnome-keyring.enable = true;" to my configuration.nix and a reboot solved my problem. thanks for the rec!
