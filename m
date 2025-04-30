From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flashlabel-yxwl: init at 1.2.1
Date: Wed, 30 Apr 2025 06:01:26 +0000
Message-ID: <350375.rc2067907022@nixpkgs.nixlore.dev>
In-Reply-To: <350375.rc2062992786@nixpkgs.nixlore.dev>
References: <350375@nixpkgs.nixlore.dev> <350375.rc2062992786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350375#discussion_r2067907022
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashlabel-yxwl/package.nix b/pkgs/by-name/fl/flashlabel-yxwl/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "flashlabel-yxwl";
> +  version = "1.2.1";
> +
> +  src = fetchurl {
> +    url = "https://help.flashlabel.com/helpdesk/attachments/150080666194";

Very helpful, thanks. That does seem to be the best we can do for now. This is the message shown:

```
Unfortunately, we cannot download file A4_Linux_Driver_Ver1.2.1.run automatically.
Please go to https://flashlabel.net/YXWL-A4driver-linux to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 A4_Linux_Driver_Ver1.2.1.run
or
  nix-prefetch-url --type sha256 file:///path/to/A4_Linux_Driver_Ver1.2.1.run
```
