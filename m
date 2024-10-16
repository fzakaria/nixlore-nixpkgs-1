From: "rbraley" <rbraley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 16 Oct 2024 07:52:39 +0000
Message-ID: <347222.rc1802546308@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1802501046@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1802501046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1802546308
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix

Thanks that was very helpful, I get an error building zen-browser itself saying it doesn't have access to zen-browser-unwrapped, but adding aarch64-linux to the supported platforms in the zen-browser-unwrapped package.nix and running `nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./pkgs/by-name/ze/zen-browser-unwrapped/package.nix {}'` is actively compiling now.
