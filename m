From: "octodi" <octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Thu, 18 Jan 2024 06:08:09 +0000
Message-ID: <281650.rc1456958799@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1456958799
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "D3vil0p3r";
> +    repo = "htb-toolkit";
> +    rev = "54e11774ea8746ea540548082d3b25c22306b4fc";
> +    hash = "sha256-QYUqdqFV9Qn+VbJTnz5hx5I0XV1nrzCoCKtRS7jBLsE=";
> +  };
> +
> +  cargoHash = "sha256-o71/BbCTTfUDDAxAPmeWy86CmiGuRUTovxkb5hCOLCc=";

hash mismatch in fixed-output derivation 

```suggestion
  cargoHash = "sha256-XDE6A6EIAUbuzt8Zb/ROfDAPp0ZyN0WQ4D1gWHjRVhg=";
```
