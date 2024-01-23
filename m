From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus can't find zvol_id
Date: Tue, 23 Jan 2024 17:25:33 +0000
Message-ID: <283250.c1906563786@nixpkgs.nixlore.dev>
In-Reply-To: <283250@nixpkgs.nixlore.dev>
References: <283250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283250#issuecomment-1906563786
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that path does appear to be hardcoded in Incus, I'm not able to recreate the error on my zfs storage pool.

Can you provide more information about your storage setup, including the output of `incus storage info <pool-name>`
