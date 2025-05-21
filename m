From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: use udevCheckHook and fix permissions of udev rules file
Date: Wed, 21 May 2025 09:26:47 +0000
Message-ID: <409344.c2897253338@nixpkgs.nixlore.dev>
In-Reply-To: <409344@nixpkgs.nixlore.dev>
References: <409344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409344#issuecomment-2897253338
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently prepping the treewide with all the `udevCheckHook`, but with my methodology i can't do it for proprietary packages anyways (they don't show up on `nix-locate`), will check this in a bit.
