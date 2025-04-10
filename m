From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Thu, 10 Apr 2025 13:56:19 +0000
Message-ID: <369574.rc2037487608@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2037487608
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-ui";
> +  version = "1.2.1";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-RROgvuq6Z05M4aClEpGSI+pYhdMSTU1EXaJvmpMQgaE=";

```suggestion
    hash = "sha256-M7W5KIo2wou1qKM2DAOvS7GyotIPkLhanj9GN5NuWUI=";
```
