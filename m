From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: init at 0.11.3
Date: Fri, 16 May 2025 07:45:44 +0000
Message-ID: <405945.rc2092520020@nixpkgs.nixlore.dev>
In-Reply-To: <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
References: <405945@nixpkgs.nixlore.dev> <405945.patch.bb1101507aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405945#discussion_r2092520020
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  disabledTests = lib.optionals (!withPodman) [
> +    # Assumes podman is installed
> +    "test_load_config_defaults"
> +  ];
> +
> +  meta = {
> +    description = "Ramalama is an open-source developer tool that simplifies the local serving of AI models from any source and facilitates their use for inference in production, all through the familiar language of containers";

```suggestion
    description = "Serving AI models locally using familiar container workflows";
    longDescription = ''
      Ramalama is an open-source developer tool that
      simplifies the local serving of AI models from any
      source and facilitates their use for inference in
      production, all through the familiar language of containers
    '';
```
