From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: NVCC aarch64 intrinsics are unsupported
Date: Tue, 31 Oct 2023 17:38:39 +0000
Message-ID: <264599.c1787682094@nixpkgs.nixlore.dev>
In-Reply-To: <264599@nixpkgs.nixlore.dev>
References: <264599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264599#issuecomment-1787682094
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is important that this patch is applied within Nixpkgs, rather than waiting for upstream to accept and apply such a fix.

This is partially correct only: for each release there's an active release branch where patches from their main branch are backported to, we mainly need to update the patchset here.

> to accept and apply such a fix.

Please file it upstream anyways. I'd very much prefer to only update our patchlevel rather than maintaining our own patches that nobody else uses.

> This patch follows the precedent set by upstream by guarding against inclusion of these intrinsics when an unsupported compiler is detected. We ensure that only NVCC is affected by this patch.

Agreed :+1: 
The approach seems OK to me.

Is there any particular reason though that this is a draft?
