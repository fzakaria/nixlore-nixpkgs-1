From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Thu, 31 Oct 2024 09:30:12 +0000
Message-ID: <341239.rc1824144136@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.992670d21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1824144136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Image and texture viewer";
> +    homepage = "https://github.com/bluescan/tacentview";
> +    license = lib.licenses.isc;

```suggestion
    homepage = "https://github.com/bluescan/tacentview";
    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${version}";
    license = lib.licenses.isc;
```
