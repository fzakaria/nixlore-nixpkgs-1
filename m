From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-container: add /run to squashfs
Date: Mon, 30 Oct 2023 14:17:59 +0000
Message-ID: <264276.c1785317884@nixpkgs.nixlore.dev>
In-Reply-To: <264276@nixpkgs.nixlore.dev>
References: <264276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264276#issuecomment-1785317884
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested since systemd-run was introduced for the? There were other issues like "ln" being missing [d156ab6](https://github.com/NixOS/nixpkgs/commit/d156ab6c9c98a5ac94d52989cb178bb2e26658af) . Maybe this is new since that was introduced.

Yeah, the image I built and ran above includes that commit.

Do you know what commit your image is built off of? I can confirm yours does fail to start.
