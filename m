From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upcloud-cli: init at 3.14.0
Date: Thu, 09 Jan 2025 00:37:43 +0000
Message-ID: <368124.rc1908034639@nixpkgs.nixlore.dev>
In-Reply-To: <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
References: <368124@nixpkgs.nixlore.dev> <368124.patch.438a86097ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368124#discussion_r1908034639
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upcloud-cli/package.nix b/pkgs/by-name/up/upcloud-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "upcloud-cli";
> +  version = "3.13.0";
> +  tag = "refs/tags/v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "UpCloudLtd";
> +    repo = "upcloud-cli";
> +    tag = tag;

`tag = v${version}`
