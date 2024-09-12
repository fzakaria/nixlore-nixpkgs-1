From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 08:39:10 +0000
Message-ID: <341087.rc1756408728@nixpkgs.nixlore.dev>
In-Reply-To: <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev> <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#discussion_r1756408728
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -1,63 +1,100 @@
> -# Builds limine with all available features.
> -
>  {

```suggestion
# Derivation containing the Limine host tool and the compiled bootloader
# artifacts for the configured architectures.
{
```

I personally prefer more descriptive comments, especially as this might not be clear to people out of the loop.
