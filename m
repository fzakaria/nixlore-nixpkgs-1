From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ideamaker: init at 4.3.3
Date: Thu, 23 May 2024 15:46:40 +0000
Message-ID: <309130.rc1611936372@nixpkgs.nixlore.dev>
In-Reply-To: <309130.rc1611698212@nixpkgs.nixlore.dev>
References: <309130@nixpkgs.nixlore.dev> <309130.rc1611698212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309130#discussion_r1611936372
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ideamaker/default.nix b/pkgs/applications/misc/ideamaker/default.nix

I learned some stuff since then and I've got it building locally without the need for `libsForQt5.callPackage`, so I can make this work.
