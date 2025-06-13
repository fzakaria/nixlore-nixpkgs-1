From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deark: init at 1.7.0
Date: Fri, 13 Jun 2025 15:38:23 +0000
Message-ID: <412132.rc2145365814@nixpkgs.nixlore.dev>
In-Reply-To: <412132.patch.66c7ea582baa@nixpkgs.nixlore.dev>
References: <412132@nixpkgs.nixlore.dev> <412132.patch.66c7ea582baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412132#discussion_r2145365814
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deark/package.nix b/pkgs/by-name/de/deark/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    install -Dm644 deark.1 $out/share/man/man1/deark.1
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Utility for file format and metadata analysis, data extraction, decompression, and image format decoding";
> +    longDescription = "Deark is a portable command-line utility that can decode certain types of files, and either convert them to a more-modern or more-readable format, or extract embedded files from them.";

```suggestion
    longDescription = ''
      Deark is a portable command-line utility that can decode certain
      types of files, and either convert them to a more-modern or
      more-readable format, or extract embedded files from them.
    '';
```
