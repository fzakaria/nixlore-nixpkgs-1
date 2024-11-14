From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b-em: init at unstable
Date: Thu, 14 Nov 2024 16:56:00 +0000
Message-ID: <291988.rc1842587176@nixpkgs.nixlore.dev>
In-Reply-To: <291988.patch.2996b7841503@nixpkgs.nixlore.dev>
References: <291988@nixpkgs.nixlore.dev> <291988.patch.2996b7841503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291988#discussion_r1842587176
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/b-/b-em/package.nix b/pkgs/by-name/b-/b-em/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}"
> +    )
> +  '';
> +
> +  enableParallelBuilds = true;
> +
> +  meta = with lib; {
> +    description = "An open source Acorn BBC Micro emulator";

```suggestion
    description = "Open source Acorn BBC Micro emulator";
```
