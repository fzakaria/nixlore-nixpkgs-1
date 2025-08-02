From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Sat, 02 Aug 2025 08:12:51 +0000
Message-ID: <423032.c3146312045@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032#issuecomment-3146312045
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm could we make available kernel modules soft fail as an alternative solution?

"Include if exist"
