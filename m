From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Thu, 27 Feb 2025 13:04:56 +0000
Message-ID: <369574.rc1973545935@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1973545935
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +          ]
> +        }"
> +    '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";

```suggestion
    description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
```
