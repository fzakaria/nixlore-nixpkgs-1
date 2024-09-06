From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Fri, 06 Sep 2024 06:26:36 +0000
Message-ID: <321599.rc1746571886@nixpkgs.nixlore.dev>
In-Reply-To: <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1746571886
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  hash =
> +    {
> +      x86_64-linux = "sha256-dB8reN5rTlY5czFH7BaRya7qBa6czAIH2NkFWZh81ek=";
> +      x86_64-darwin = "sha256-tpUcduCPCbVVaYZZOhWdPlN6SW3LGZPWSO9bDStVDms=";
> +      aarch64-darwin = "sha256-V8QGF3Dpuy9I6CqKsJRHBHRdaLhc4XKZkv/rI7zs+qQ=";
> +    }
> +    ."${stdenvNoCC.system}" or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}");
> +  version = "0.0.7";

```suggestion
```
