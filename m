From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-vkcapture does not add Game Capture to OBS Studio
Date: Wed, 31 Jul 2024 17:34:36 +0000
Message-ID: <331330.c2261022795@nixpkgs.nixlore.dev>
In-Reply-To: <331330@nixpkgs.nixlore.dev>
References: <331330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331330#issuecomment-2261022795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove **both** those packages and use `(pkgs.wrapOBS { plugins = [ pkgs.obs-studio-plugins.obs-vkcapture ]; })` instead
