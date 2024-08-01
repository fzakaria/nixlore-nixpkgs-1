From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] apptainer, singularity: precede system-level bin paths in `defaultPath` and fix `singularity` image running
Date: Thu, 01 Aug 2024 07:35:07 +0000
Message-ID: <324426.rc1699583312@nixpkgs.nixlore.dev>
In-Reply-To: <324426.rc1699126247@nixpkgs.nixlore.dev>
References: <324426@nixpkgs.nixlore.dev> <324426.rc1699126247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324426#discussion_r1699583312
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md

Thanks. I now see that security wrappers on nixos take the highest priority.

The only part I'm concerned about is `PATH` (env) taking priority over `makeBinPath [ ... ]`.
