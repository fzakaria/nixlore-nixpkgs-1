From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-advanced-masks: init at 1.1.0
Date: Sun, 16 Mar 2025 09:55:08 +0000
Message-ID: <360018.rc1997546295@nixpkgs.nixlore.dev>
In-Reply-To: <360018.rc1986365972@nixpkgs.nixlore.dev>
References: <360018@nixpkgs.nixlore.dev> <360018.rc1986365972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360018#discussion_r1997546295
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix

If you `callPackage` it in your config, yes.

You would need to add one line to `pkgs/applications/video/obs-studio/plugins/default.nix`, I think.
