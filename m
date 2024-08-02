From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Fri, 02 Aug 2024 23:48:55 +0000
Message-ID: <331862.rc1702403779@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1702393680@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1702393680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1702403779
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''

I don't know hooks very well, so I do everything in the pre and post phases, for fear of breaking things
