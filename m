From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jamulus: 3.10.0 -> 3.11.0
Date: Sun, 08 Dec 2024 11:36:03 +0000
Message-ID: <362464.rc1874769479@nixpkgs.nixlore.dev>
In-Reply-To: <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev> <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464#discussion_r1874769479
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix

This package is using `libsForQt5.callPackage`. As it doesn't depend on that anymore, better to rewrite it to `callPackage` (and even better to move directly to `pkgs/by-name` because automatic migration script cannot do this)
