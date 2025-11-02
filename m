From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pidgin3: init at 2.92.1
Date: Sun, 02 Nov 2025 09:20:03 +0000
Message-ID: <350411.rc2484552467@nixpkgs.nixlore.dev>
In-Reply-To: <350411.patch.55aeb6ea547b@nixpkgs.nixlore.dev>
References: <350411@nixpkgs.nixlore.dev> <350411.patch.55aeb6ea547b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350411#discussion_r2484552467
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pidgin3/package.nix b/pkgs/by-name/pi/pidgin3/package.nix

Perhaps adding a `versionCheckHook` could be nice?
