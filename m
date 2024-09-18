From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seabios: build non-CSM version for use by incus, lxd, etc?
Date: Wed, 18 Sep 2024 14:09:53 +0000
Message-ID: <342650.c2358580912@nixpkgs.nixlore.dev>
In-Reply-To: <342650@nixpkgs.nixlore.dev>
References: <342650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342650#issuecomment-2358580912
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anderson's PR looks good - to add it to incus it just seems to need a symlink to `seabios.bin` dropped in the link farm directory that has already the OVMF files?

Yeah I suspect that’s where incus is looking for it. We should probably also add a test case to the incus virtual-machine test which creates a BIOS VM using the config you shared, and ensures it boots.
