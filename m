From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curlFull,curlHTTP3: unable to make HTTP3 requests, "installed libcurl version doesn't support this"
Date: Sat, 29 Jun 2024 22:24:02 +0000
Message-ID: <322711.c2198361712@nixpkgs.nixlore.dev>
In-Reply-To: <322711@nixpkgs.nixlore.dev>
References: <322711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322711#issuecomment-2198361712
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use `nix-shell` it works today (didn't work before) but having it be installed through my nixos config (which is using home-manager) doesn't work... odd (and no, I don't have another _explicit_ curl installation)
