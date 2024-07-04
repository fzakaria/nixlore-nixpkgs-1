From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-helix: init at 20240618
Date: Thu, 04 Jul 2024 12:20:29 +0000
Message-ID: <324544.rc1665631836@nixpkgs.nixlore.dev>
In-Reply-To: <324544.patch.bd9e118b3a9a@nixpkgs.nixlore.dev>
References: <324544@nixpkgs.nixlore.dev> <324544.patch.bd9e118b3a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324544#discussion_r1665631836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp -r ${helix}/lib/runtime/grammars/* $out/lib/runtime/grammars/
> +    installShellCompletion contrib/completion/hx.{bash,fish,zsh}
> +    mkdir -p $out/share/{applications,icons/hicolor/256x256/apps}
> +    cp contrib/Helix.desktop $out/share/applications
> +    cp contrib/helix.png $out/share/icons/hicolor/256x256/apps
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

And subsequent fixups.
