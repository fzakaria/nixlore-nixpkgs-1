From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Mon, 28 Apr 2025 12:31:55 +0000
Message-ID: <361701.rc2063560337@nixpkgs.nixlore.dev>
In-Reply-To: <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2063560337
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "audiveris";
> +  version = "5.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Audiveris";
> +    repo = "audiveris";
> +    rev = "refs/tags/${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
(new shorthand)
