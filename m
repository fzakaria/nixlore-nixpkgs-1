From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: 4.8.6.0 -> 4.8.7.2
Date: Mon, 26 May 2025 20:48:17 +0000
Message-ID: <409251.c2910608698@nixpkgs.nixlore.dev>
In-Reply-To: <409251@nixpkgs.nixlore.dev>
References: <409251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409251#issuecomment-2910608698
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you can manually add amnezia-vpn package to systemd unit path to register the service.
```nix
  systemd.packages = [ pkgs.amnezia-vpn ];
  ```
