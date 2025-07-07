From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Mon, 07 Jul 2025 10:32:09 +0000
Message-ID: <423032.c3044382982@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032#issuecomment-3044382982
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah `tpm-tis` seems to be present from your logs. Okay so we only need to make `tpm-crb` optional I think?
