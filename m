From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 20 Aug 2025 18:13:20 +0000
Message-ID: <421549.c3207540388@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3207540388
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alois31, regarding your review comment, have your concerns been addressed in the discussion? If yes, I'd say there are no blockers for this PR and we can try either pinging a committer or posting the PR in the NixOS Discourse thread, [according to CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-can-i-get-a-committer-to-look-at-my-pr).

EDIT: nvm, just read your message
> Ideally the breaking changes would be documented before

I agree, even if the previous setup was broken, it's worth mentioning this in the release notes, out of caution. If QEMU VMs are broken after an update/rollback, it's important for users to find out why that is happening.
