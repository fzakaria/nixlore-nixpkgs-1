From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 12:59:52 +0000
Message-ID: <285941.rc1718372116@nixpkgs.nixlore.dev>
In-Reply-To: <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev> <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#discussion_r1718372116
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/mono/default.nix b/pkgs/development/tools/godot/4/mono/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    description = "Free and Open Source 2D and 3D game engine";
> +    license = licenses.mit;
> +    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
> +    maintainers = with maintainers; [ ilikefrogs101 ];
> +    mainProgram = "godot4-mono";
> +  };
> +
> +  passthru = {

```suggestion
  passthru = {
```
`passthru` should precede `meta` attribute.
