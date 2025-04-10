From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Thu, 10 Apr 2025 13:54:09 +0000
Message-ID: <369574.rc2037481688@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.5af4b5e675d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2037481688
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-notification/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-notification";
> +  version = "1.0.4";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-8nftekHFI07oDdOGhUgSQoMIFYflFDU/unsPrWvURTw=";

```suggestion
    hash = "sha256-X86mXwaS8k3gXxKM6a88YkfTyWtXv5mW6KLBIAwKBtg=";
```
