From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencl-caps-viewer: init at 1.20
Date: Fri, 20 Jun 2025 03:06:06 +0000
Message-ID: <418314.rc2157952849@nixpkgs.nixlore.dev>
In-Reply-To: <418314@nixpkgs.nixlore.dev>
References: <418314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418314#discussion_r2157952849
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/opencl-caps-viewer/default.nix b/pkgs/tools/graphics/opencl-caps-viewer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mainProgram = "OpenCLCapsViewer";
> +    description = "OpenCL hardware capability viewer";
> +    longDescription = ''
> +      Client application to display hardware implementation details for devices supporting the OpenCL API by Khronos.
> +      The hardware reports can be submitted to a public online database that allows comparing different devices, browsing available features, extensions, formats, etc.
> +    '';
> +    homepage = "https://opencl.gpuinfo.org/";
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
