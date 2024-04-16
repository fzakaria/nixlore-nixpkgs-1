From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: fix startup when authType = "none"
Date: Tue, 16 Apr 2024 19:21:28 +0000
Message-ID: <304052.rc1567842305@nixpkgs.nixlore.dev>
In-Reply-To: <304052.patch.90e673b1b8e3@nixpkgs.nixlore.dev>
References: <304052@nixpkgs.nixlore.dev> <304052.patch.90e673b1b8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304052#discussion_r1567842305
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freshrss-none-auth.nix b/nixos/tests/freshrss-none-auth.nix

thanks for also providing the test.

cloud you please add it to `nixos/tests/all-tests.nix`

and add the test at `pkgs/servers/web-apps/freshrss/default.nix` to `passthru.tests`

this way when updating the package the test is run automatically.
