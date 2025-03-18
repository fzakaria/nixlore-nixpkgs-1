From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Tue, 18 Mar 2025 08:08:07 +0000
Message-ID: <384323.rc2000430616@nixpkgs.nixlore.dev>
In-Reply-To: <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev> <384323.patch.3e77df99289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#discussion_r2000430616
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
> @@ -1,102 +1,74 @@
> [...]
> -        postPatch = null;
> -      })
> -    else
> -      null;
> -in
> -rustPlatform.buildRustPackage {
> -  inherit pname version;
> +  version = "nightly-2025-03-16";

```suggestion
  version = "0-nightly-2025-03-16";
```
There is a new policy that all versions must start with a digit.
