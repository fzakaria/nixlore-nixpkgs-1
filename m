From: "alliumm" <alliumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-occ: work with sudo disabled
Date: Sun, 01 Jun 2025 02:00:43 +0000
Message-ID: <380211.c2926275505@nixpkgs.nixlore.dev>
In-Reply-To: <380211@nixpkgs.nixlore.dev>
References: <380211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380211#issuecomment-2926275505
X-GitHub-Login: alliumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`runuser` will not prompt for a password. It will only work if the calling user already has permission to run a command as the nextcloud user.

making admins call the occ script with sudo if they need that functionality seems reasonable though. in that case it could be removed.
