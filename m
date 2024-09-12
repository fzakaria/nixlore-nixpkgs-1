From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Thu, 12 Sep 2024 20:03:48 +0000
Message-ID: <334674.rc1757507409@nixpkgs.nixlore.dev>
In-Reply-To: <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1757507409
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-core/default.nix b/pkgs/development/python-modules/proton-core/default.nix
> @@ -9,21 +9,23 @@
> [...]
> -    hash = "sha256-072XuHvgWludlFwp/tqLpuAU89vzifFhwQ01FuiCoL8=";
> +    hash = "sha256-IiKmtgcCSe2q3qaNuUSaC/D/vSQzVq7w8VN2Xq81+tQ=";
>    };
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
