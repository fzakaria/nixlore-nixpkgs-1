From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofaxip: init at 1.4-2
Date: Tue, 10 Jun 2025 17:28:18 +0000
Message-ID: <391990.rc2138435462@nixpkgs.nixlore.dev>
In-Reply-To: <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
References: <391990@nixpkgs.nixlore.dev> <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391990#discussion_r2138435462
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofaxip/package.nix b/pkgs/by-name/go/gofaxip/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "gonicus";
> +    repo = "gofaxip";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Fo/sNXE/GdTImg0Kd3QxWDlpJgN2OJNxX2YjL50kzW0=";
> +  };
> +
> +  vendorHash = null;
> +

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];

```
