From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 10:36:38 +0000
Message-ID: <352330.rc1824235800@nixpkgs.nixlore.dev>
In-Reply-To: <352330.patch.40386f1a37ac@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.patch.40386f1a37ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1824235800
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    longDescription = ''
> +      swaylock-pulgins is a fork of swaylock, a screen locking utility for Wayland compositors.
> +      On top of the usual swaylock features, it allow you to use a
> +      subcommand to generate the lockscreen background.
> +
> +      Important note: You need to set "security.pam.services.swaylock-plugin = {};" manually.
> +    '';
> +    inherit (final.src.meta) homepage;

```suggestion
    homepage = "https://github.com/mstoeckl/swaylock-plugin";
```

Same as `pname` being a "constant" and thus should be replaced with the actual value.
