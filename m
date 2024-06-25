From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.networking.gns3-server -> ubridge problems
Date: Tue, 25 Jun 2024 14:44:43 +0000
Message-ID: <322415.c2189159562@nixpkgs.nixlore.dev>
In-Reply-To: <322415@nixpkgs.nixlore.dev>
References: <322415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322415#issuecomment-2189159562
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello !
Thanks for reporting this issue.
I believe this is a duplicate of #292258.
This PR #303442 should fix your issue with the broken gns3 / ubridge integration.
The PR is waiting for a final review, and a sponsor with merge rights.
