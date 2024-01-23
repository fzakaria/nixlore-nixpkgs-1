From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/pam: remove pam_cgfs
Date: Tue, 23 Jan 2024 23:48:42 +0000
Message-ID: <283283.c1907104235@nixpkgs.nixlore.dev>
In-Reply-To: <283283@nixpkgs.nixlore.dev>
References: <283283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283283#issuecomment-1907104235
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if upstream documented this, together with some reasoning somewhere referenceable - but this PR will have to do as that reference. Checking the dep list, I think calls on dropping `pam` from `lxc` alongside dropping this from the module, as it doesn't appear to be used for anything but the pam module.
