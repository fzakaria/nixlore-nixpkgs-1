From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sat, 08 Feb 2025 13:18:17 +0000
Message-ID: <380312.rc1947797741@nixpkgs.nixlore.dev>
In-Reply-To: <380312.patch.5f411a7f057e@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev> <380312.patch.5f411a7f057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1947797741
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Setup hook for configuring and wrapping applications based on libcosmic";
> +    maintainers = with lib.maintainers; [
> +      nyabinary
> +      thefossguy
> +    ];

I've been using COSMIC for a while and would be happy to help maintain it in nixpkgs. Feel free to add me to the maintainers list if you want to :)

```suggestion
    maintainers = with lib.maintainers; [
      nyabinary
      thefossguy
      HeitorAugustoLN
    ];
```
