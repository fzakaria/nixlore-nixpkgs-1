From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: 1.0.0 -> 1.1.1
Date: Wed, 20 Mar 2024 19:44:05 +0000
Message-ID: <297171.c2010485002@nixpkgs.nixlore.dev>
In-Reply-To: <297171@nixpkgs.nixlore.dev>
References: <297171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297171#issuecomment-2010485002
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank : Ok, I was mostly worried about https://github.com/NixOS/nixpkgs/blob/56614a4a4acd8a538066721922300b6377b56030/pkgs/os-specific/linux/tiscamera/0001-udev-rules-fix-install-location.patch.

However, it appears upstream fixed this part so it should theoretically work well without any patch.

Better have something that builds.
