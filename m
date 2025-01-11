From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zug: add a patch to include algorithm
Date: Sat, 11 Jan 2025 18:12:53 +0000
Message-ID: <368070.rc1912135436@nixpkgs.nixlore.dev>
In-Reply-To: <368070.patch.70515a57c4ca@nixpkgs.nixlore.dev>
References: <368070@nixpkgs.nixlore.dev> <368070.patch.70515a57c4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368070#discussion_r1912135436
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
> @@ -15,6 +16,12 @@ stdenv.mkDerivation rec {
>      rev = "v${version}";
>      hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BQ=";
>    };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/arximboldi/zug/pull/42.patch";

```suggestion
      url = "https://github.com/arximboldi/zug/commit/c8c74ada30d931e40636c13763b892f20d3ce1ae.patch";
```
Better to reference the commit and not the entire PR.
