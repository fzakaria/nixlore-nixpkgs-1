From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 25 Apr 2026 10:58:53 +0000
Message-ID: <363992.rc3141849716@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc3141817739@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc3141817739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r3141849716
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix

No. Using `updateScript`  on the top-level is correct in this case and should not go to `pasthru`. It's just duplicated in the meta section. So `meta.updateScript` can be removed.

https://github.com/NixOS/nixpkgs/blob/0c434a538d1e44c23539ad5976771871a9e6bc2a/pkgs/build-support/build-mozilla-mach/default.nix#L6
