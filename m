From: "nhey" <nhey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Wed, 07 Feb 2024 09:29:00 +0000
Message-ID: <266467.rc1481171321@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1452767188@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1452767188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1481171321
X-GitHub-Login: nhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix

After orbax-checkpoint version 0.4.3 I run into failures at runtime with the current version of tensorstore. I see despite the title that the orbax version is at 0.4.8 here.
