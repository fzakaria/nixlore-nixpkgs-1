From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Sat, 14 Dec 2024 10:10:12 +0000
Message-ID: <288955.rc1885011232@nixpkgs.nixlore.dev>
In-Reply-To: <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev> <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1885011232
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffpb/package.nix b/pkgs/by-name/ff/ffpb/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "ffpb";
> +  version = "0.4.1";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
