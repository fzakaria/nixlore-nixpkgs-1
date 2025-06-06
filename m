From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprsplit: 0.48.1-unstable-2025-05-03 -> 0.49.0
Date: Fri, 06 Jun 2025 16:18:40 +0000
Message-ID: <409902.c2949783679@nixpkgs.nixlore.dev>
In-Reply-To: <409902@nixpkgs.nixlore.dev>
References: <409902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409902#issuecomment-2949783679
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @fufexan updated this package in #405365 which changed the ref using version to a rev (looks like this was necessary to get a version that would build with the upgraded Hyprland version). It'll need a manual update to restore that behavior. I'll try to create a PR if I get time today.
