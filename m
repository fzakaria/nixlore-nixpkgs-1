From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fosrl-gerbil: init at 1.0.0
Date: Mon, 09 Jun 2025 12:41:29 +0000
Message-ID: <414975.rc2135649839@nixpkgs.nixlore.dev>
In-Reply-To: <414975.patch.f605e57c4b21@nixpkgs.nixlore.dev>
References: <414975@nixpkgs.nixlore.dev> <414975.patch.f605e57c4b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414975#discussion_r2135649839
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-gerbil/package.nix b/pkgs/by-name/fo/fosrl-gerbil/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  pkgs,

We don't use `pkgs` in Nixpkgs, since package attributes are dynamically called using `callPackage`. Please call `iptables` normally.
