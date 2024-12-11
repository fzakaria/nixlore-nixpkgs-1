From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Wed, 11 Dec 2024 04:39:43 +0000
Message-ID: <361006.c2533615399@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2533615399
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, increasing the nix-daemon file limit (`systemd.services.nix-daemon.serviceConfig.LimitNOFILE = lib.mkForce 16777216;`) also doesn't change anything. I have no clue where the limit actually comes from.
