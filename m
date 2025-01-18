From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.frigate: 5.3.0 -> 5.6.0
Date: Sat, 18 Jan 2025 02:03:35 +0000
Message-ID: <371866.rc1920928358@nixpkgs.nixlore.dev>
In-Reply-To: <371866.patch.7971e368d9df@nixpkgs.nixlore.dev>
References: <371866@nixpkgs.nixlore.dev> <371866.patch.7971e368d9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371866#discussion_r1920928358
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix b/pkgs/development/python-modules/pytest-homeassistant-custom-component/default.nix

If you need this package, then the reverse dependency should likely land in `pkgs/server/home-assistant/python-modules/` instead, and be called from the overridden package set of home-assistant, where we have the pytest runner already available.
