From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: 3.17.1 -> 3.18
Date: Mon, 24 Feb 2025 14:32:43 +0000
Message-ID: <384769.c2678609663@nixpkgs.nixlore.dev>
In-Reply-To: <384769@nixpkgs.nixlore.dev>
References: <384769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384769#issuecomment-2678609663
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this do to this relnote entry: 

> SECURITY NOTE: Thanks to Leonid Krolle Bi.Zone for discovering a JSON type security vulnerability that caused a segmentation fault in the server. (CVE-2024-53580) This has now been fixed. (PR#1810)

https://github.com/esnet/iperf/releases/tag/3.18
