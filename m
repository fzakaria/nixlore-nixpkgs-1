From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Fri, 16 Aug 2024 13:08:50 +0000
Message-ID: <335110.rc1719819373@nixpkgs.nixlore.dev>
In-Reply-To: <335110.rc1719807170@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev> <335110.rc1719807170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#discussion_r1719819373
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

Perhaps just “The … variables” (there are unlikely to be many), or “Some variables will be …. The affected variables are: …”.
