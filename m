From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dwlmsg: init at 0-unstable-YYYY-MM-DD
Date: Sat, 09 Nov 2024 08:52:08 +0000
Message-ID: <354700.rc1835319585@nixpkgs.nixlore.dev>
In-Reply-To: <354700.patch.dce27ba0f23b@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev> <354700.patch.dce27ba0f23b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700#discussion_r1835319585
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwlmsg/default.nix b/pkgs/by-name/dw/dwlmsg/default.nix
> @@ -0,0 +1,16 @@
> +let

i don't think this should exist here? at least i don't see any other packages with it you should be able to build it without this by running `nix-build -A dwlmsg`
