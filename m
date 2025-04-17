From: "joaoymoreira" <joaoymoreira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Thu, 17 Apr 2025 22:18:02 +0000
Message-ID: <390356.rc2049712464@nixpkgs.nixlore.dev>
In-Reply-To: <390356.rc2017489018@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.rc2017489018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r2049712464
X-GitHub-Login: joaoymoreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix

There's no need to build this from source. Gradle/Java support on nixpkgs/nix is bad, hence making it a hard/unfeasible task.
