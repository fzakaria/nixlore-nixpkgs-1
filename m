From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torzu: init at unstable 12.15.24
Date: Tue, 31 Dec 2024 10:42:29 +0000
Message-ID: <368370.rc1900046552@nixpkgs.nixlore.dev>
In-Reply-To: <368370.patch.a476cb19a613@nixpkgs.nixlore.dev>
References: <368370@nixpkgs.nixlore.dev> <368370.patch.a476cb19a613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368370#discussion_r1900046552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  '';
> +
> +  postInstall = "
> +    install -Dm444 $src/dist/72-yuzu-input.rules $out/lib/udev/rules.d/72-yuzu-input.rules
> +  ";
> +
> +  meta = {
> +    description = "torzu is a fork of yuzu, an open-source Nintendo Switch emulator.";

```suggestion
    description = "Fork of yuzu, an open-source Nintendo Switch emulator";
```
