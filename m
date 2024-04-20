From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 20 Apr 2024 19:33:51 +0000
Message-ID: <303682.rc1573380513@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1573380513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -572,6 +572,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - The `mpich` package expression now requires `withPm` to be a list, e.g. `"hydra:gforker"` becomes `[ "hydra" "gforker" ]`.
>  
> +- To facilitate dependency injection, the `imgui` package now builds a static
> +  archive using vcpkg' CMake rules. It now installs "impl" headers selectively
> +  instead of by a wildcard. Use `imgui.src` to if you just want to access the
> +  unpacked sources.

```suggestion
- To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
  It now installs "impl" headers selectively instead of by a wildcard. Use `imgui.src` to if you just want to access the unpacked sources.
```
easier to read and we don't have an 80 line length limit in nixpkgs anyway
