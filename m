From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Mon, 09 Dec 2024 22:32:58 +0000
Message-ID: <363626.rc1876856376@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1876856376
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/gui.nix b/pkgs/by-name/mu/multipass/gui.nix
> @@ -0,0 +1,75 @@
> [...]
> +      google/protobuf/timestamp.proto
> +  '';
> +
> +  postFixup = ''
> +    mv $out/bin/multipass_gui $out/bin/multipass.gui
> +
> +    substituteInPlace $out/share/applications/multipass.gui.autostart.desktop \
> +      --replace-fail "Exec=multipass.gui" "Exec=$out/bin/multipass.gui" \

```suggestion
```
https://github.com/NixOS/nixpkgs/issues/308324
