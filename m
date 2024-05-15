From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 15:14:07 +0000
Message-ID: <311971.r2058325150@nixpkgs.nixlore.dev>
In-Reply-To: <311971@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#pullrequestreview-2058325150
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this. I still have a full nix setup sitting on disk waiting to go into production.

Are you able to confirm that umount and networking turn down after the shutdown script? I think that's it for the spindown, but I don't know if there's other supporting mechanisms in nix that need to be there to support the cluster at shutdown.
