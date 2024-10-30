From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Wed, 30 Oct 2024 16:53:52 +0000
Message-ID: <288955.rc1823040602@nixpkgs.nixlore.dev>
In-Reply-To: <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev> <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1823040602
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffpb/package.nix b/pkgs/by-name/ff/ffpb/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
Since it is only used as a binary.
