From: "milanglacier" <milanglacier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~/startwm.sh doesn't override services.xrdp.defaultWindowManager
Date: Fri, 28 Nov 2025 09:12:25 +0000
Message-ID: <372265.c3588482383@nixpkgs.nixlore.dev>
In-Reply-To: <372265@nixpkgs.nixlore.dev>
References: <372265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372265#issuecomment-3588482383
X-GitHub-Login: milanglacier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirm I have the same issue, xrdp does not respect `~/startwm.sh` but always use `/etc/startwm.sh` as the launch script.
