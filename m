From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 01:10:50 +0000
Message-ID: <320599.rc1823651399@nixpkgs.nixlore.dev>
In-Reply-To: <320599.rc1823649680@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.rc1823649680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1823651399
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix

Would be almost trivial if not for

- https://github.com/isl-org/Open3D/pull/6587
- https://github.com/isl-org/Open3D/issues/6831
