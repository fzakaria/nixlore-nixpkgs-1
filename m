From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-systemd: improve default ethernet network matching
Date: Sat, 23 Nov 2024 18:00:13 +0000
Message-ID: <347283.c2495561186@nixpkgs.nixlore.dev>
In-Reply-To: <347283@nixpkgs.nixlore.dev>
References: <347283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347283#issuecomment-2495561186
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke networkd+useDHCP on LXC containers. Fix submitted here: https://github.com/NixOS/nixpkgs/pull/358519
