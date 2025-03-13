From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication
Date: Thu, 13 Mar 2025 12:51:40 +0000
Message-ID: <388063.c2721152777@nixpkgs.nixlore.dev>
In-Reply-To: <388063@nixpkgs.nixlore.dev>
References: <388063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388063#issuecomment-2721152777
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record: Package authors will still need to have this line if they package a pre-built app, but don't want to replace the bundled electron.

I did not remove those instances.
