From: "fflores97" <fflores97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Mon, 16 Feb 2026 22:00:53 +0000
Message-ID: <398523.c3910676337@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3910676337
X-GitHub-Login: fflores97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue today as well with failed mount due to network connectivity problems and then the mounts got orphaned. Solved with a reboot
