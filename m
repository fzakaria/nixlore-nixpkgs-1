From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch2pr: init at 0.22.0
Date: Sat, 24 Feb 2024 11:05:08 +0000
Message-ID: <291104.rc1501403237@nixpkgs.nixlore.dev>
In-Reply-To: <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
References: <291104@nixpkgs.nixlore.dev> <291104.patch.13fbea497021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291104#discussion_r1501403237
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patch2pr/package.nix b/pkgs/by-name/pa/patch2pr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule rec {
> +  pname = "patch2pr";
> +  version = "0.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bluekeyes";
> +    repo = "patch2pr";
> +    rev = "v0.21.0";

```suggestion
    rev = "v${version}";
```
