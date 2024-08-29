From: "Cyberczy" <Cyberczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyviz: init at 2.0.0a2
Date: Thu, 29 Aug 2024 01:58:53 +0000
Message-ID: <331290.rc1735471142@nixpkgs.nixlore.dev>
In-Reply-To: <331290.rc1734952932@nixpkgs.nixlore.dev>
References: <331290@nixpkgs.nixlore.dev> <331290.rc1734952932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331290#discussion_r1735471142
X-GitHub-Login: Cyberczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyviz/package.nix b/pkgs/by-name/ke/keyviz/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      genericName = pname;
> +      comment = meta.description;
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Keyviz is a free and open-source tool to visualize your keystrokes ⌨️  and 🖱️ mouse actions in real-time";

Done
