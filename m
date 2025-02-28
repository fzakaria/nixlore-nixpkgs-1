From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Fri, 28 Feb 2025 21:25:51 +0000
Message-ID: <378845.rc1976026108@nixpkgs.nixlore.dev>
In-Reply-To: <378845.r2651797496@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev> <378845.r2651797496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#discussion_r1976026108
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee_slicer/package.nix b/pkgs/by-name/ly/lychee_slicer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  buildInputs = [
> +    xorg.libxshmfence
> +  ];
> +
> +  meta = with lib; {
> +    description = "An all-in-one 3D slicer for resin and FDM printers.";

```suggestion
    description = "All-in-one 3D slicer for resin and FDM printers";
```

See more details in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.

See also the note about `mainProgram` there, I'm sure you can set that here?
