From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 29 Jan 2025 12:03:39 +0000
Message-ID: <265771.rc1933760403@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1933760403
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,195 @@
> [...]
>      description = "Tiny alternative Discord client";
> +    longDescription = ''
> +      Dorion is an alternative Discord client aimed towards lower-spec or
> +      storage-sensitive PCs that supports themes, plugins, and more!
> +    '';
> +    changelog = "https://github.com/SpikeHD/Dorion/releases/tag/v${version}";
> +    downloadPage = "https://github.com/SpikeHD/Dorion/releases/tag/v${version}";
>      license = lib.licenses.gpl3Only;

```suggestion
    license = with lib.licenses; [
      gpl3Only
      cc0 # Shelter
    ];
```
