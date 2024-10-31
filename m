From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Thu, 31 Oct 2024 09:29:16 +0000
Message-ID: <341239.rc1824142951@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1824142951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  meta = {
> +    description = "C++ library providing linear algebra and various utility functions";
> +    longDescription = ''
> +      A C++ library implementing linear algebra, text and file IO, UTF-N conversions,
> +      containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
> +    '';
> +    homepage = "https://github.com/bluescan/tacent";
> +    license = lib.licenses.isc;

```suggestion
    homepage = "https://github.com/bluescan/tacent";
    changelog = "https://github.com/bluescan/tacent/releases/tag/v${version}";
    license = lib.licenses.isc;
```
