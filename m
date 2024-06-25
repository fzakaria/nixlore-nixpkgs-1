From: "sgrimee" <sgrimee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librenms: lnms script fails due to file ownership
Date: Tue, 25 Jun 2024 08:58:26 +0000
Message-ID: <322344.c2188354941@nixpkgs.nixlore.dev>
In-Reply-To: <322344@nixpkgs.nixlore.dev>
References: <322344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322344#issuecomment-2188354941
X-GitHub-Login: sgrimee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just pushed a proposed fix in PR #315390.
It removes the check and adjusts the existing lnms wrapper in the `librenms` module to use the correct user.
