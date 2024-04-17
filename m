From: "dltompki" <dltompki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM does not accept password
Date: Wed, 17 Apr 2024 05:33:48 +0000
Message-ID: <283135.c2060387364@nixpkgs.nixlore.dev>
In-Reply-To: <283135@nixpkgs.nixlore.dev>
References: <283135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283135#issuecomment-2060387364
X-GitHub-Login: dltompki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you may guess by the above commit, I am also having this problem. 

Note that setting `services.displayManager.sddm.wayland.enable = false` did not solve the problem.

Also note that I recently had to downgrade my sddm theme to qt5, otherwise only the default theme would load. Could this be related? https://github.com/dylantompkins/nixos-flake/commit/988f688b1f323463279b8859106aef6420a1f6b0
