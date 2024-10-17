From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: optionally hide buy button
Date: Thu, 17 Oct 2024 00:28:19 +0000
Message-ID: <349147.rc1803952641@nixpkgs.nixlore.dev>
In-Reply-To: <349147.rc1803948250@nixpkgs.nixlore.dev>
References: <349147@nixpkgs.nixlore.dev> <349147.rc1803948250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349147#discussion_r1803952641
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix

That was my initial plan but we'd have to rework the packaging cause I currently don't see a way to override `immich.web`. Do you?
