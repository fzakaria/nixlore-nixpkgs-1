From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix aarch64-darwin
Date: Thu, 08 Feb 2024 15:33:16 +0000
Message-ID: <287255.rc1483174101@nixpkgs.nixlore.dev>
In-Reply-To: <287255.patch.d56c63c3263c@nixpkgs.nixlore.dev>
References: <287255@nixpkgs.nixlore.dev> <287255.patch.d56c63c3263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287255#discussion_r1483174101
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eigen/default.nix b/pkgs/development/libraries/eigen/default.nix

> Might it make sense to only apply the patch for darwin since the build seems to be just fine on other systems?

The original MR doesn't seem darwin-specific, and I personally dislike conditional patches (they're kind of like extra moving pieces, it's too real for my small reptile brain). We wouldn't save much either because once you have to bootstrap for one platform it's already "expensive"? I'm open to hear other opinions though
