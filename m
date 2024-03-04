From: "scientiac" <scientiac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KDE Connect Incompatible Version
Date: Mon, 04 Mar 2024 15:16:05 +0000
Message-ID: <293184.c1976817864@nixpkgs.nixlore.dev>
In-Reply-To: <293184@nixpkgs.nixlore.dev>
References: <293184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293184#issuecomment-1976817864
X-GitHub-Login: scientiac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you remember to replace `libsForQt5.kdeconnect-kde` with `kdePackages.kdeconnect-kde` in your config? I'm 99.9% sure that would be the issue, as kdeconnect works for me with the latter option set. Basically all the 1libsForQt5`packages are renamed as`kdePackages` on Plasma 6. You will have to do this manually in your config files.

@chewblacka 
This fixed the issue, but there should have been a notice or warning or an error like “libsForQt5” is replaced by “kdePackages” like nix always does… Should I close the issue?
