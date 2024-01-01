From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-stage-1: Remove systemd-gpt-auto-generator
Date: Mon, 01 Jan 2024 00:08:02 +0000
Message-ID: <277703.c1873062025@nixpkgs.nixlore.dev>
In-Reply-To: <277703@nixpkgs.nixlore.dev>
References: <277703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277703#issuecomment-1873062025
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YHNdnzj Ah, that's a good point. Regardless, we would always be using `root=fstab`, and then `systemd-gpt-auto-generator` would still be literally never doing anything. So regardless of that, `systemd-gpt-auto-generator` is never doing anything and we might as well remove it until we actually support it.
