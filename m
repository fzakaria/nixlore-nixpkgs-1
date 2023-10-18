From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] CUDA EULA references
Date: Wed, 18 Oct 2023 13:27:36 +0000
Message-ID: <261720.rc1363882847@nixpkgs.nixlore.dev>
In-Reply-To: <261720.patch.4eada881138c@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev> <261720.patch.4eada881138c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720#discussion_r1363882847
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -877,6 +877,28 @@ in mkLicense lset) ({
> [...]
> +    shortName = "CUDA EULA";
> +    fullName = "CUDA Toolkit End User License Agreement (EULA)";
> +    url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
> +    free = false;
> +  };
> +
> +  nvidiaCudaRedist = {
> +    shortName = "CUDA EULA";

```suggestion
    shortName = "CUDA EULA Redistributable";
```
