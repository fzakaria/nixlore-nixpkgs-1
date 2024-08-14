From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_2: fix latestCompatibleLinuxPackages
Date: Wed, 14 Aug 2024 15:54:32 +0000
Message-ID: <334642.c2289177236@nixpkgs.nixlore.dev>
In-Reply-To: <334642@nixpkgs.nixlore.dev>
References: <334642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334642#issuecomment-2289177236
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for a backport btw because I already did the correct thing in https://github.com/NixOS/nixpkgs/pull/334640 (because the last 2.2 bump wasn't backported).
