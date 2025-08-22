From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdl: 2023.11.26 -> 2024.08.15.1
Date: Fri, 22 Aug 2025 01:21:43 +0000
Message-ID: <349860.rc2292463461@nixpkgs.nixlore.dev>
In-Reply-To: <349860.patch.225734c1107b@nixpkgs.nixlore.dev>
References: <349860@nixpkgs.nixlore.dev> <349860.patch.225734c1107b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349860#discussion_r2292463461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdl/package.nix b/pkgs/by-name/yt/ytmdl/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "ytmdl";
> +  version = "2024.08.15.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "deepjyoti30";
> +    repo = "ytmdl";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
