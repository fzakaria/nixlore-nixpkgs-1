From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumiPackages.pulumi-language-scala: init at 0.3.2
Date: Sun, 16 Mar 2025 14:25:03 +0000
Message-ID: <390358.rc1997630414@nixpkgs.nixlore.dev>
In-Reply-To: <390358.r2688711597@nixpkgs.nixlore.dev>
References: <390358@nixpkgs.nixlore.dev> <390358.r2688711597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390358#discussion_r1997630414
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-scala.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-scala.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "pulumi-language-scala";
> +  version = "0.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "VirtusLab";
> +    repo = "besom";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
