From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-omada-exporter: initial commit of package
Date: Fri, 01 Nov 2024 11:44:45 +0000
Message-ID: <304688.rc1825730841@nixpkgs.nixlore.dev>
In-Reply-To: <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
References: <304688@nixpkgs.nixlore.dev> <304688.patch.8aa766b3e662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304688#discussion_r1825730841
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-omada-exporter/package.nix b/pkgs/by-name/pr/prometheus-omada-exporter/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoModule rec {
> +  pname = "omada-exporter";
> +  version = "v0.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "charlie-haley";
> +    repo = "omada_exporter";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
