From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copycat: init at 001
Date: Fri, 06 Sep 2024 16:22:52 +0000
Message-ID: <340103.rc1747397083@nixpkgs.nixlore.dev>
In-Reply-To: <340103@nixpkgs.nixlore.dev>
References: <340103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340103#discussion_r1747397083
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/CopyCat/ccat.nix b/pkgs/tools/misc/CopyCat/ccat.nix

Please move this to `pkgs/by-name/co/copycat/package.nix`
you may need to nixfmt as well
