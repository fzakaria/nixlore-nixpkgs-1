From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Mon, 17 Feb 2025 13:42:49 +0000
Message-ID: <382537.rc1958264482@nixpkgs.nixlore.dev>
In-Reply-To: <382537.patch.9c5f86aa9a50@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev> <382537.patch.9c5f86aa9a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#discussion_r1958264482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/image2display/package.nix b/pkgs/by-name/im/image2display/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildDotnetModule {
> +  pname = "image2display";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "chenxuuu";
> +    repo = "image2display";
> +    tag = "${version}";

```suggestion
    tag = version;
```
