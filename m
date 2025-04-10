From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes Segmentation fault
Date: Thu, 10 Apr 2025 16:38:35 +0000
Message-ID: <397617.c2794475968@nixpkgs.nixlore.dev>
In-Reply-To: <397617@nixpkgs.nixlore.dev>
References: <397617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397617#issuecomment-2794475968
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It concerns me that it isn't widespread knowledge that NixOS has a stable, supported version. Several downstream consumers depend on the stable release cycle of NixOS; `unstable` is not the only supported branch for NixOS.

Resolved
<del>
@r-vdp, as a committer, it is incredibly distressing to learn that you aren't aware of NixOS' channel status. It is an important responsibility for a maintainer to judge when backports are warranted, and for a committer to know how we as a software distribution... distribute software.
</del>

I'm reopening this until #373480 is backported. (`patchelfUnstable` will possibly need to be upgraded)
