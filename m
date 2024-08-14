From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Wed, 14 Aug 2024 15:11:56 +0000
Message-ID: <331717.c2289080167@nixpkgs.nixlore.dev>
In-Reply-To: <331717@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#issuecomment-2289080167
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `zfs_2_2.passthru.latestCompatibleLinuxPackages`, see https://github.com/NixOS/nixpkgs/pull/334642, which applies the patch suggested above.
