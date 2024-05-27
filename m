From: "gabm" <gabm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Mon, 27 May 2024 08:30:20 +0000
Message-ID: <303790.c2132945983@nixpkgs.nixlore.dev>
In-Reply-To: <303790@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#issuecomment-2132945983
X-GitHub-Login: gabm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is blocking the update of virtualbox to versions newer than 7.0.12. That would be required to resolve https://github.com/NixOS/nixpkgs/issues/312336, which is affecting many users (compatibility with kernels 6.9+). 

What can be done to get this merged?
