From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-dnssec-exporter: init
Date: Fri, 12 Apr 2024 09:11:28 +0000
Message-ID: <302375.rc1562277769@nixpkgs.nixlore.dev>
In-Reply-To: <302375.patch.33d6119bc9bd@nixpkgs.nixlore.dev>
References: <302375@nixpkgs.nixlore.dev> <302375.patch.33d6119bc9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302375#discussion_r1562277769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-u7X8v7h1aL8B1el4jFzGRKHvnaK+Rz0OCitaC6xgyjw=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/chrj/prometheus-dnssec-exporter";
```
that is easier to click on in review
