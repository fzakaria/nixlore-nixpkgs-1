From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apptainer, singularity: refactor defaultPath substitution
Date: Thu, 23 May 2024 14:06:24 +0000
Message-ID: <306716.rc1611765910@nixpkgs.nixlore.dev>
In-Reply-To: <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
References: <306716@nixpkgs.nixlore.dev> <306716.patch.2ab024029523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306716#discussion_r1611765910
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix

Whoops, the branch-off... I'll be in support of backporting these changes: 1) I think it's very important to have a working singularity in the release, 2) singularity is more or less a leaf package
