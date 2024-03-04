From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KDE Connect Incompatible Version
Date: Mon, 04 Mar 2024 08:37:43 +0000
Message-ID: <293184.c1976013130@nixpkgs.nixlore.dev>
In-Reply-To: <293184@nixpkgs.nixlore.dev>
References: <293184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293184#issuecomment-1976013130
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you remember to replace `libsForQt5.kdeconnect-kde` with `kdePackages.kdeconnect-kde` in your config? I'm 99.9% sure that would be the issue, as kdeconnect works for me with the latter option set. Basically all the 1libsForQt5` packages are renamed as `kdePackages` on Plasma 6. You will have to do this manually in your config files.
