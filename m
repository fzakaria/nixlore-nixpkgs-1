From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2-to-ndi: init at 0-unstable-2022-09-14
Date: Tue, 12 Nov 2024 14:08:31 +0000
Message-ID: <279586.rc1838167999@nixpkgs.nixlore.dev>
In-Reply-To: <279586.patch.7c9ed8196298@nixpkgs.nixlore.dev>
References: <279586@nixpkgs.nixlore.dev> <279586.patch.7c9ed8196298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279586#discussion_r1838167999
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l2-to-ndi/package.nix b/pkgs/by-name/v4/v4l2-to-ndi/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  curl,
> +  avahi,
> +  ndi,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "v4l2-to-ndi";
> +  version = "unstable-2022-09-14";

```suggestion
  version = "0-unstable-2022-09-14";
```
I missed this last time.
