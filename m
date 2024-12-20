From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudquery: init at 6.11.2
Date: Fri, 20 Dec 2024 11:19:53 +0000
Message-ID: <357718.rc1893818168@nixpkgs.nixlore.dev>
In-Reply-To: <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
References: <357718@nixpkgs.nixlore.dev> <357718.patch.d5a20c03aa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357718#discussion_r1893818168
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/package.nix b/pkgs/by-name/cl/cloudquery/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +buildGoModule rec {
> +  pname = "cloudquery";
> +  version = "6.11.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudquery";
> +    repo = "cloudquery";
> +    rev = "refs/tags/cli-v${version}";

Nit. For this you need to rebase onto master.
```suggestion
    tag = "cli-v${version}";
```
