From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seabios: build non-CSM version for use by incus, lxd, etc?
Date: Wed, 18 Sep 2024 00:53:44 +0000
Message-ID: <342650.c2357273839@nixpkgs.nixlore.dev>
In-Reply-To: <342650@nixpkgs.nixlore.dev>
References: <342650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342650#issuecomment-2357273839
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m curious how you got non-UEFI VMs in incus. I didn’t realize that was a thing. :)

Anyway I’m happy to help integrate on the incus side as it’s probably just another firmware to expose, but I don’t know anything about seabios. If it’s just some build config changes, maybe it’s easiest to open a PR in draft for discussion?
