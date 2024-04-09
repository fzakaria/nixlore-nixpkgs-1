From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Tue, 09 Apr 2024 08:06:15 +0000
Message-ID: <290496.rc1557168074@nixpkgs.nixlore.dev>
In-Reply-To: <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.patch.433ed98f0dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1557168074
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ophcrack \
> +      --prefix PATH : "${libsForQt5.qtbase}/bin"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Password crack based on the faster time-memory trade-off. With MySQL and Cisco PIX Algorithm patches";

```suggestion
    description = "Password crack based on the faster time-memory trade-off, with MySQL and Cisco PIX Algorithm patches";
```
