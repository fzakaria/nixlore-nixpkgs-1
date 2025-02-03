From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] part-db: init at 1.14.5
Date: Mon, 03 Feb 2025 20:08:49 +0000
Message-ID: <365249.rc1939960244@nixpkgs.nixlore.dev>
In-Reply-To: <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
References: <365249@nixpkgs.nixlore.dev> <365249.patch.10e92c183213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365249#discussion_r1939960244
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  srcWithVendor = php.buildComposerProject ({
> +    inherit pname version;
> +
> +    src = fetchFromGitHub {
> +      owner = "Part-DB";
> +      repo = "Part-DB-server";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
