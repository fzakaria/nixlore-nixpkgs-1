From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Tue, 01 Apr 2025 19:53:45 +0000
Message-ID: <378845.rc2023591703@nixpkgs.nixlore.dev>
In-Reply-To: <378845.patch.f7b90766f139@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev> <378845.patch.f7b90766f139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#discussion_r2023591703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = with lib; {
> +    description = "All-in-one 3D slicer for resin and FDM printers";
> +    homepage = "https://lychee.mango3d.io/";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ tarinaky ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "lychee";
> +  };

```suggestion
  meta = {
    description = "All-in-one 3D slicer for resin and FDM printers";
    homepage = "https://lychee.mango3d.io/";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ tarinaky ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "lychee";
  };
```

See #371862.
