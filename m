From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] the-dark-mod: init at 2.12
Date: Mon, 18 Nov 2024 17:36:31 +0000
Message-ID: <356578.rc1846999917@nixpkgs.nixlore.dev>
In-Reply-To: <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
References: <356578@nixpkgs.nixlore.dev> <356578.patch.559cab0e33d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356578#discussion_r1846999917
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/the-dark-mod-assets/package.nix b/pkgs/by-name/th/the-dark-mod-assets/package.nix

I'd just make this a sub-file from `the-dark-mod-unwrapped` and make it `passthru.assets`.

I _think_ that's the more common pattern, but I speak mostly from an experience of packages needing to i.e: build a webui.
