From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stack-client: init at 5.3.1
Date: Sat, 15 Feb 2025 22:20:26 +0000
Message-ID: <381552.rc1957201090@nixpkgs.nixlore.dev>
In-Reply-To: <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
References: <381552@nixpkgs.nixlore.dev> <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381552#discussion_r1957201090
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/st/stack-client/kdsingleapplication.nix b/pkgs/st/stack-client/kdsingleapplication.nix

This should not go into `stack-client/`, but into `pkgs/by-name/kd/kdsingleapplaction/package.nix` - and in a separate commit.
