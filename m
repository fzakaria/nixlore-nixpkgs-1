From: "interdependence" <interdependence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Sat, 09 Mar 2024 14:00:25 +0000
Message-ID: <282317.c1986865104@nixpkgs.nixlore.dev>
In-Reply-To: <282317@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#issuecomment-1986865104
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me, but worth noting that it works only when systemd is enabled in initrd.
