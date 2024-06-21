From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialgram: init at 5.4.1.1
Date: Fri, 21 Jun 2024 14:55:22 +0000
Message-ID: <321531.rc1649077545@nixpkgs.nixlore.dev>
In-Reply-To: <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
References: <321531@nixpkgs.nixlore.dev> <321531.patch.9e2357e0dfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321531#discussion_r1649077545
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  tdesktop,

Aliases are not allowed in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/cafba5f9aa857651d6e59ebec7f759e6c56dc107/pkgs/top-level/aliases.nix#L1309
