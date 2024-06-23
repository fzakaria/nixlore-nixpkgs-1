From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages: Frameworks 6.2.x -> 6.3
Date: Sun, 23 Jun 2024 18:17:17 +0000
Message-ID: <318031.c2185259983@nixpkgs.nixlore.dev>
In-Reply-To: <318031@nixpkgs.nixlore.dev>
References: <318031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318031#issuecomment-2185259983
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with this part of nixpkgs but I have a feeling something is getting left behind-- pkgs/development/libraries/kde-frameworks/srcs.nix is still on 5.116 and running the suggested update script doesn't advance it. This leaves e.g. extra-cmake-modules on 5.116.0, which is quite a bit behind.

Do you know why this could be happening?
