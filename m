From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-provider-aws: init at 1.28.11
Date: Fri, 21 Feb 2025 19:36:24 +0000
Message-ID: <273001.rc1966068405@nixpkgs.nixlore.dev>
In-Reply-To: <273001.r2634044454@nixpkgs.nixlore.dev>
References: <273001@nixpkgs.nixlore.dev> <273001.r2634044454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273001#discussion_r1966068405
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cloud-provider-aws/default.nix b/pkgs/applications/networking/cluster/cloud-provider-aws/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "cloud-provider-aws";
> +  version = "1.28.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubernetes";
> +    repo = "cloud-provider-aws";
> +    rev = "v${version}";
> +    sha256 = "sha256-v+RTrcjEfo4A9DhPWElwSp8wYQ9HAt4p+8cQqSsy7ak=";

```suggestion
    tag = "v${version}";
    hash = "sha256-v+RTrcjEfo4A9DhPWElwSp8wYQ9HAt4p+8cQqSsy7ak=";
```
