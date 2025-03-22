From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofaxip: init at 1.4-2
Date: Sat, 22 Mar 2025 16:52:36 +0000
Message-ID: <391990.rc2008812943@nixpkgs.nixlore.dev>
In-Reply-To: <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
References: <391990@nixpkgs.nixlore.dev> <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391990#discussion_r2008812943
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofaxip/package.nix b/pkgs/by-name/go/gofaxip/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-Fo/sNXE/GdTImg0Kd3QxWDlpJgN2OJNxX2YjL50kzW0=";
> +  };
> +
> +  vendorHash = null;
> +
> +  CI = "1";

```suggestion
  env.CI = "1";
```
