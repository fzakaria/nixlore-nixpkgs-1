From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] google-cloud-bigtable-tool: init at 0.12.0
Date: Mon, 16 Oct 2023 05:59:33 +0000
Message-ID: <261259.c1763781355@nixpkgs.nixlore.dev>
In-Reply-To: <261259@nixpkgs.nixlore.dev>
References: <261259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261259#issuecomment-1763781355
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the platforms meta attribute from both package definition, as I was informed that it is being automatically being set for all goModules and `platforms = platforms.all` was wrong anyways.
