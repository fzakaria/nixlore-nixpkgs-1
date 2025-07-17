From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 1.91.0 -> 1.97.0
Date: Thu, 17 Jul 2025 17:06:54 +0000
Message-ID: <420345.rc2213870876@nixpkgs.nixlore.dev>
In-Reply-To: <420345.rc2213820453@nixpkgs.nixlore.dev>
References: <420345@nixpkgs.nixlore.dev> <420345.rc2213820453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420345#discussion_r2213870876
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix

Sounds good, will do. I've always been surprised that using `with lib;` like that has been the standard pattern in `nixpkgs`, so very happy to change that :)
