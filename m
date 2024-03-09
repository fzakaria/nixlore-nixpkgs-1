From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: init at 0.2.2
Date: Sat, 09 Mar 2024 15:22:36 +0000
Message-ID: <292581.rc1518588813@nixpkgs.nixlore.dev>
In-Reply-To: <292581.rc1518571884@nixpkgs.nixlore.dev>
References: <292581@nixpkgs.nixlore.dev> <292581.rc1518571884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292581#discussion_r1518588813
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seabird/package.nix b/pkgs/by-name/se/seabird/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    substituteInPlace main.go --replace-fail 'version = "dev"' 'version = "${version}"'
> +  '';
> +
> +  preBuild = ''
> +    go generate internal/icon/icon.go
> +  '';
> +
> +  install = ''

Fixed, I must have been drunk when I wrote this recipe…
