From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxeddsa: init at 2.0.0, python312Packages.xeddsa: init at 1.1.0
Date: Wed, 30 Apr 2025 10:51:19 +0000
Message-ID: <402972.rc2068425234@nixpkgs.nixlore.dev>
In-Reply-To: <402972.patch.726d7ab9d134@nixpkgs.nixlore.dev>
References: <402972@nixpkgs.nixlore.dev> <402972.patch.726d7ab9d134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402972#discussion_r2068425234
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxeddsa/default.nix b/pkgs/development/libraries/libxeddsa/default.nix

Also, please address the [CI failure](https://github.com/NixOS/nixpkgs/actions/runs/14747481486/job/41397463903?pr=402972#step:6:16) by moving this to `pkgs/by-name`.
