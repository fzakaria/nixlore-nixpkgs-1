From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Mon, 17 Mar 2025 22:45:03 +0000
Message-ID: <389441.rc1999780941@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc1997656086@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc1997656086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r1999780941
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    pulsectl
> +    pygobject3
> +  ];
> +

```nix 
{
  python3Packages,
  fetchPypi,
  gtk3,
  libappindicator,
  gobject-introspection,
  ladspaPlugins,
  # pulse-vumeter,
  wrapGAppsHook,
  libpulseaudio,
  # noise-suppression-for-voice,
}:
```

Adding those like this would be an option? Maybe I can try to package those as well. Also pulse-vumeter does not have a license mentioned yet.
