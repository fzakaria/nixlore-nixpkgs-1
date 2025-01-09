From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Thu, 09 Jan 2025 08:11:40 +0000
Message-ID: <325545.rc1908323567@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1908323567
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ripgrep,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "seagoat";
> +  version = "0.50.1";
> +  pyproject = true;
> +

```suggestion

  src = fetchFromGitHub {
    owner = "kantord";
    repo = "SeaGOAT";
    tag = "v${version}";
    hash = "sha256-tf3elcKXUwBqtSStDksOaSN3Q66d72urrG/Vab2M4f0=";
  };

```
