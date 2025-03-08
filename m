From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocatcli: init at 1.0.6
Date: Sat, 08 Mar 2025 13:47:08 +0000
Message-ID: <388101.rc1986084530@nixpkgs.nixlore.dev>
In-Reply-To: <388101.patch.18d69a9d14f1@nixpkgs.nixlore.dev>
References: <388101@nixpkgs.nixlore.dev> <388101.patch.18d69a9d14f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388101#discussion_r1986084530
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gocatcli/package.nix b/pkgs/by-name/go/gocatcli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "deadc0de6";
> +    repo = "gocatcli";
> +    tag = "v${version}";
> +    hash = "sha256-qB7BDPDGcngPhd82V4FrsycFd7CNb6hPaHJQ+ECmo48=";
> +  };
> +
> +  vendorHash = "sha256-gJfqnxCTKXmTH8L4qjSXzTr+LsP+jzzivfQOplRkfao=";
> +

add nix-update-script, versionCheckHook
