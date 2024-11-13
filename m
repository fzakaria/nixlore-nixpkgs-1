From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: disable some hanging Darwin Hydra builds
Date: Wed, 13 Nov 2024 17:41:05 +0000
Message-ID: <355159.c2474313361@nixpkgs.nixlore.dev>
In-Reply-To: <355159@nixpkgs.nixlore.dev>
References: <355159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355159#issuecomment-2474313361
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the Hydra Darwin builders have had a lot of issues recently so we are sure this isn’t related to their general recent hanging problems?

I'm fairly sure these remaining hanging builds are the truly broken ones. The timed out tab of Hydra (trunk) used to be 100+ items long, and it suddenly dropped to ~70 around that time the Darwin machines were rolled back to macOS 14.
