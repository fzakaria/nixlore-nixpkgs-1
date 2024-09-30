From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdi: init at 1.7.1
Date: Mon, 30 Sep 2024 11:29:27 +0000
Message-ID: <344977.rc1780936078@nixpkgs.nixlore.dev>
In-Reply-To: <344977.rc1779462525@nixpkgs.nixlore.dev>
References: <344977@nixpkgs.nixlore.dev> <344977.rc1779462525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344977#discussion_r1780936078
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
> @@ -0,0 +1,3 @@
> +{ python3Packages }:

Ok, I will go with the current implementation then.

While I was looking to create a PR to document this choice, I realized that this is already the recommended process: https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function
