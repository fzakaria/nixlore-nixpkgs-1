From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 55 -> 56
Date: Sun, 28 Jan 2024 01:10:04 +0000
Message-ID: <269668.c1913396206@nixpkgs.nixlore.dev>
In-Reply-To: <269668@nixpkgs.nixlore.dev>
References: <269668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269668#issuecomment-1913396206
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried on a fresh NixOS install on a different laptop and I am getting the same issue. Must be something about my nix config. I am installing gsconnect like this:
```
environment.systemPackages = [ pkgs.gnome45Extensions."gsconnect@andyholmes.github.io" ];
```
