From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Tue, 04 Jun 2024 16:03:37 +0000
Message-ID: <317131.rc1626272515@nixpkgs.nixlore.dev>
In-Reply-To: <317131.patch.4f620f5c5554@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.patch.4f620f5c5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r1626272515
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7529,6 +7529,12 @@
>      githubId = 127353;
>      name = "Geoffrey Huntley";
>    };
> +  giang = {

please move these changes to another commit like `maintainers: add giang`
