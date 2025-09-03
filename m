From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Wed, 03 Sep 2025 07:56:44 +0000
Message-ID: <418378.c3248113772@nixpkgs.nixlore.dev>
In-Reply-To: <418378@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#issuecomment-3248113772
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and included https://github.com/NixOS/nixpkgs/pull/439771 to fix the occ env vars problem.
I also found a crash with this new feature: https://github.com/nextcloud/photos/pull/3148
