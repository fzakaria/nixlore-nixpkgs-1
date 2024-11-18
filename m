From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Mon, 18 Nov 2024 16:27:53 +0000
Message-ID: <356385.c2483530426@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2483530426
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was a hash mismatch with cloud-hypervisor. Fixed. @ofborg build alfis workstyle mullvad chiptrack cloud-hypervisor conduwuit xdg-desktop-portal-cosmic

I guess you forgot to reset your branch to the upstream one, so you accidentally overrode my fixed hash with the outdated one when rebasing.
But it should be okay now.
