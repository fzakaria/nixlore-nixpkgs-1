From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdi: init at 1.7.1
Date: Mon, 30 Sep 2024 11:16:39 +0000
Message-ID: <344977.rc1780920855@nixpkgs.nixlore.dev>
In-Reply-To: <344977.rc1779462525@nixpkgs.nixlore.dev>
References: <344977@nixpkgs.nixlore.dev> <344977.rc1779462525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344977#discussion_r1780920855
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpp/package.nix b/pkgs/by-name/zp/zpp/package.nix
> @@ -0,0 +1,3 @@
> +{ python3Packages }:

Yes, I thought too. This is why I wanted to ask hexa, and he said "just use the by-name approach, dealing with `all-packages.nix` is too annoying".
