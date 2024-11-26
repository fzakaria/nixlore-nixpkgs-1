From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Tue, 26 Nov 2024 22:47:58 +0000
Message-ID: <359437.rc1859330780@nixpkgs.nixlore.dev>
In-Reply-To: <359437.patch.438effdc7ab5@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev> <359437.patch.438effdc7ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#discussion_r1859330780
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4165,6 +4165,12 @@
>      githubId = 71959829;
>      name = "Cleeyv";
>    };
> +  clemjvdm = {

please split the maintainer list change into a separate commit, preceeding the commit that introduces the package
