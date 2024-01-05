From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-wrapped: init at 0.1.1
Date: Fri, 05 Jan 2024 22:33:45 +0000
Message-ID: <278998.rc1443483832@nixpkgs.nixlore.dev>
In-Reply-To: <278998@nixpkgs.nixlore.dev>
References: <278998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278998#discussion_r1443483832
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-unwrapped/package.nix b/pkgs/by-name/cm/cmd-unwrapped/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "YiNNx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-9GyeJFU8wLl2kCnrwZ+j+PwCRS17NvzgSCpulhXHYqQ=";
> +  };
> +
> +  cargoSha256 = "sha256-i6LgLvLMDF696Tpn4yVA1XNuaTrABLVg3SgclHBq6Go=";

```suggestion
  cargoHash = "sha256-i6LgLvLMDF696Tpn4yVA1XNuaTrABLVg3SgclHBq6Go=";
```
