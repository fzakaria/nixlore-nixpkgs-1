From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hardhat-nvim: add dependencies
Date: Mon, 18 Mar 2024 13:46:43 +0000
Message-ID: <296902.c2003958886@nixpkgs.nixlore.dev>
In-Reply-To: <296902@nixpkgs.nixlore.dev>
References: <296902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296902#issuecomment-2003958886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are overseer and telescope mandatory dependencies ? I find that a bit strange, if they are optional I would leave them out to minimize potential breakage. Not everyone is using telescope either.

Actually, only `plenary` is a real "dependency". Let's keep only this one.
