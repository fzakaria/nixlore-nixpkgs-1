From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kulala-fmt: init at 1.1.0
Date: Fri, 26 Jul 2024 03:28:20 +0000
Message-ID: <329830.rc1692442512@nixpkgs.nixlore.dev>
In-Reply-To: <329830.rc1692416416@nixpkgs.nixlore.dev>
References: <329830@nixpkgs.nixlore.dev> <329830.rc1692416416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329830#discussion_r1692442512
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/mistweaverco/kulala-fmt/cmd/kulalafmt.VERSION=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "An opinionated 🦄 .http and .rest 🐼 files linter 💄 and  formatter";

OK
