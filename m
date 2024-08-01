From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvmi: 0.12.0 -> 0.14.0-unstable-2024-08-06, libkvmi: init at 1.1.0-unstable-2023-12-13
Date: Thu, 01 Aug 2024 19:23:58 +0000
Message-ID: <328873.c2263805844@nixpkgs.nixlore.dev>
In-Reply-To: <328873@nixpkgs.nixlore.dev>
References: <328873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328873#issuecomment-2263805844
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The not-so-simple one, if you don't want to take maintainership is: Split your `libvmi: 0.12.0 -> 0.14.0...` patch into three patches: One that moves the package to `pkgs/by-name`, one that formats it and one that updates it. It is really hard to review the patchset this way, that's why I'd like to see this patch splitted.

@matthiasbeyer: Thanks for hanging in there! The main Xen PR was merged, so I can finish up with this PR.
As requested, the `libvmi` update commit has been split in three separate patches. I do plan on maintaining this package, and you haven't been a maintainer since [e9304d7](https://github.com/NixOS/nixpkgs/commit/e9304d7d3d3b09f36213e3e29c9075cf5f6e8569), I just requested one final review from you as the sole LibVMI maintainer before the package was orphaned.

---

- Passes `nixpkgs-hammering libvmi -e attribute-typo`. (`libVersion` is not a typo.)

- Result of `nixpkgs-review pr 328873` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

    6 packages built:

- libkvmi
- libkvmi.dev
- libkvmi.lib
- libvmi
- libvmi.dev
- libvmi.lib
