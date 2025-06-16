From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Mon, 16 Jun 2025 03:38:33 +0000
Message-ID: <416090.rc2148988474@nixpkgs.nixlore.dev>
In-Reply-To: <416090.rc2148960255@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.rc2148960255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2148988474
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  vendorHash = "sha256-0E/9fONanSxb2Tv5wKIpf1J/A6Hdge23xy3r6pFyV9E=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

good catch
