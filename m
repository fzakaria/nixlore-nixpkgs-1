From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add famfo; carapace-bridge: init at 1.2.3
Date: Mon, 17 Feb 2025 14:02:19 +0000
Message-ID: <380979.rc1958292310@nixpkgs.nixlore.dev>
In-Reply-To: <380979.patch.3a42b1eb90f1@nixpkgs.nixlore.dev>
References: <380979@nixpkgs.nixlore.dev> <380979.patch.3a42b1eb90f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380979#discussion_r1958292310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  # buildGoModule try to run `go mod vendor` instead of `go work vendor` on the
> +  # workspace if proxyVendor is off
> +  proxyVendor = true;
> +  vendorHash = "sha256-R2sk5yqhF+5pVWxCnEx+EKTvNPzg32/JguLMu6R3ETM=";
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
