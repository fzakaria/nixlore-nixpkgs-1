From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swaync cannot download album art
Date: Sat, 01 Feb 2025 19:28:25 +0000
Message-ID: <340623.c2629080983@nixpkgs.nixlore.dev>
In-Reply-To: <340623@nixpkgs.nixlore.dev>
References: <340623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340623#issuecomment-2629080983
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it is enough to add `pkgs.gnome.gvfs` to `environment.systemPackages` or `home.packages` without enabling any service.
