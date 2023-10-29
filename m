From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedds-cxx: init at v0.10.4
Date: Sun, 29 Oct 2023 00:35:24 +0000
Message-ID: <263036.c1783953247@nixpkgs.nixlore.dev>
In-Reply-To: <263036@nixpkgs.nixlore.dev>
References: <263036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263036#issuecomment-1783953247
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your current commit should be separated into one commit adding you as a maintainer with the format `maintainers: add <handle>` and one initializing the package. The commits should be in that particular order.

The placement of your package should be `pkgs/by-name/so/some-package/package.nix` if possible (:
