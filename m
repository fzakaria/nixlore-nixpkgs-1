From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Mon, 05 Feb 2024 19:27:17 +0000
Message-ID: <284971.c1927881971@nixpkgs.nixlore.dev>
In-Reply-To: <284971@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#issuecomment-1927881971
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use this (by copy pasting the modified file into my packages directory and then importing the custom package) and it seems to fail with the following error:

@Suyashtnt you might wanna test it with the `master` not `nixos-unstable` branch. For me both work only with the runtime library and/or the feature flag
