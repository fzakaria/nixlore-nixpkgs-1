From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: 3.2.2 -> 3.3.1
Date: Fri, 25 Jul 2025 14:03:27 +0000
Message-ID: <424973.rc2231169319@nixpkgs.nixlore.dev>
In-Reply-To: <424973.patch.d98ae63c216b@nixpkgs.nixlore.dev>
References: <424973@nixpkgs.nixlore.dev> <424973.patch.d98ae63c216b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424973#discussion_r2231169319
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amarok/package.nix b/pkgs/by-name/am/amarok/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      kdnssd
> +      kio
> +      kpackage
> +      kstatusnotifieritem
> +      ktexteditor
> +      threadweaver
> +
> +      curl

Only put packages that are really within `with` scope into the block, to ease reading and static analysis
