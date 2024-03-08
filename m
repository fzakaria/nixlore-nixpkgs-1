From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add openfga package
Date: Fri, 08 Mar 2024 23:36:19 +0000
Message-ID: <294367.rc1518412158@nixpkgs.nixlore.dev>
In-Reply-To: <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
References: <294367@nixpkgs.nixlore.dev> <294367.patch.2302a3b07e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294367#discussion_r1518412158
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga/package.nix b/pkgs/by-name/op/openfga/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "openfga";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "openfga";
> +    repo = pname;

```suggestion
    repo = "openfga";
```

using pname like this is discouraged.
