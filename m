From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprpanel: init at 0-unstable-2025-06-20
Date: Tue, 03 Jun 2025 15:20:34 +0000
Message-ID: <379994.rc2124217827@nixpkgs.nixlore.dev>
In-Reply-To: <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
References: <379994@nixpkgs.nixlore.dev> <379994.patch.ec97846845d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379994#discussion_r2124217827
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprpanel/package.nix b/pkgs/by-name/hy/hyprpanel/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ]
> +      ++ lib.optional enableCuda gpustat
> +    ))
> +  ] ++ (lib.optionals (stdenv.hostPlatform.system == "x86_64-linux") [ gpu-screen-recorder ]);
> +
> +  # NOTE: no update script as dependencies must be kept in sync with upstream
> +  # and it is problematic to do it in an update script. I don't have push
> +  # access to r-ryantm's repo, so I will just do updates manually

```suggestion
  # NOTE: no update script as dependencies must be kept in sync with upstream
  # and it is problematic to do it in an update script
```

just this much is enough.
