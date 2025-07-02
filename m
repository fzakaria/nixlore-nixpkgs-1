From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] linuxPackages_ham: fold into standard kernels
Date: Wed, 02 Jul 2025 08:11:47 +0000
Message-ID: <420276.c3026895036@nixpkgs.nixlore.dev>
In-Reply-To: <420276@nixpkgs.nixlore.dev>
References: <420276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420276#issuecomment-3026895036
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel changes are generally exempt from staging, because most rebuilds are of out of tree modules and not very big, and the consensus has been that it's better to send kernel updates straight to master to get them out quickly.  For configuration changes like this, what we generally try to do is merge them at the same time as a round of updates, so no extra rebuilds are induced by the configuration change.  (In my opinion it might be better to have a branch for queued configuration changes that gets combined with kernel updates, but that hasn't happened yet.)
