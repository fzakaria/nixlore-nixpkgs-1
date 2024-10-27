From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Sun, 27 Oct 2024 08:57:58 +0000
Message-ID: <351512.rc1818015816@nixpkgs.nixlore.dev>
In-Reply-To: <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1818015816
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
> @@ -0,0 +1,5 @@
> +# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
> +
> +This setup hook attempts to run `xdt-autogen` in `configurePhase`. This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.

> `configurePhase`

`xdtAutogenPhase`? :joy:

```
$ nix log .#xfce.libxfce4ui | grep "Running phase"                                            
Running phase: unpackPhase
Running phase: patchPhase
Running phase: xdtAutogenPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: glibPreFixupPhase
Running phase: giDiscoverSelf
Running phase: glibPreFixupPhase
Running phase: giDiscoverSelf
Running phase: glibPreFixupPhase
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
```
