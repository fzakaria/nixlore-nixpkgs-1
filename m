From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] menulibre: init at 2.2.3
Date: Mon, 05 Feb 2024 15:22:19 +0000
Message-ID: <264513.c1927246297@nixpkgs.nixlore.dev>
In-Reply-To: <264513@nixpkgs.nixlore.dev>
References: <264513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264513#issuecomment-1927246297
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the derivation to only use a single call `substituteInPlace` on the setup script. 
The data_dir still works the same. The `.desktop` file now only has `Exec=menulibre` instead of `Exec=/nix/store/*/bin/menulibre`, which should be fine, right? There's many other packages with `.desktop` files like this.
