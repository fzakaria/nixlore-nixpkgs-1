From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt-cli: init at 2.04
Date: Tue, 16 Jul 2024 11:42:10 +0000
Message-ID: <326360.rc1679243581@nixpkgs.nixlore.dev>
In-Reply-To: <326360.patch.596adef98132@nixpkgs.nixlore.dev>
References: <326360@nixpkgs.nixlore.dev> <326360.patch.596adef98132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326360#discussion_r1679243581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  CGO_ENABLED = 1;
> +
> +  meta = {
> +    description = "A command-line interface for Picocrypt";

```suggestion
    description = "Command-line interface for Picocrypt";
```
