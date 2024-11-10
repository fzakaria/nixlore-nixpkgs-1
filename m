From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 17:41:06 +0000
Message-ID: <350645.c2466821991@nixpkgs.nixlore.dev>
In-Reply-To: <350645@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#issuecomment-2466821991
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one last little nitpick, could there be an option to enable/disable adding the pdsadmin scripts to `environment.systemPackages`? just `pds.pdsadmin.enable` or something like that, and have it default to the same value as the `pds.enable` option. that way folks don't get confused about needing to add them separately.
