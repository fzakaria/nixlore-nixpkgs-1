From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbforwarder: init at 1.4.0
Date: Thu, 17 Apr 2025 04:47:10 +0000
Message-ID: <396783.rc2048223329@nixpkgs.nixlore.dev>
In-Reply-To: <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
References: <396783@nixpkgs.nixlore.dev> <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396783#discussion_r2048223329
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbforwarder/package.nix b/pkgs/by-name/ad/adbforwarder/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "adbforwarder";
> +  version = "1.4";
> +
> +  src = fetchzip {
> +    url = "https://github.com/alvr-org/ADBForwarder/releases/download/v${version}/ADBForwarder-linux-x64.zip";
> +    sha256 = "sha256-ECyaeFJbFceTDvKJLvdHC+ZJpugUN5k4p5IQbiNeZrk=";

```suggestion
    hash = "sha256-ECyaeFJbFceTDvKJLvdHC+ZJpugUN5k4p5IQbiNeZrk=";
```
