From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: init at 0.1.11
Date: Wed, 31 Jul 2024 12:19:37 +0000
Message-ID: <316209.rc1698414257@nixpkgs.nixlore.dev>
In-Reply-To: <316209.rc1698382795@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev> <316209.rc1698382795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209#discussion_r1698414257
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

You're right, I'll add `meta.mainProgram`. Also, out of the two dependencies, I guess `cleanit` is useful to have for cleaning up subtitles, but `trakit` might not be used as much as an executable.
