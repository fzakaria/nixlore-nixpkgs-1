From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 18 Feb 2024 09:01:20 +0000
Message-ID: <288841.rc1493693272@nixpkgs.nixlore.dev>
In-Reply-To: <288841.r1887162101@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.r1887162101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493693272
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
> @@ -0,0 +1,67 @@
> +{ lib

If this builder is still quite limited, please add a comment explaining its limitations so that others don't get confused when it doesn't work.
