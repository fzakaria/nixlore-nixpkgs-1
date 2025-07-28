From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Mon, 28 Jul 2025 15:40:29 +0000
Message-ID: <423032.c3127826026@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032#issuecomment-3127826026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gotcha, I changed the code to only check the crb module.
