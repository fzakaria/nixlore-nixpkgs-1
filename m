From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.deployer: 6.8.0 -> 7.3.3
Date: Mon, 04 Mar 2024 13:47:23 +0000
Message-ID: <293250.c1976619255@nixpkgs.nixlore.dev>
In-Reply-To: <293250@nixpkgs.nixlore.dev>
References: <293250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293250#issuecomment-1976619255
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I though I made the upgrade the other day, I might have forgot that commit during a rebase!

Could you update the derivation and use the new PHP/Composer builder?

See this as reference: https://github.com/NixOS/nixpkgs/pull/225401/commits/3e9ada551f3b47b1b92c116e0106149d553c9b9d
