From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Sun, 19 Jan 2025 12:59:02 +0000
Message-ID: <375043.rc1921548669@nixpkgs.nixlore.dev>
In-Reply-To: <375043.patch.089fa2b54207@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev> <375043.patch.089fa2b54207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#discussion_r1921548669
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix

Thanks, module should be updated as well:

https://github.com/NixOS/nixpkgs/blob/84ed163a938bf27ba6839667444fc2b9a134aa2e/nixos/modules/services/accessibility/speechd.nix#L24
