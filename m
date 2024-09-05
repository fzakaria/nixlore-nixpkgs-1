From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imapsync: 2.229 -> 2.290
Date: Thu, 05 Sep 2024 01:34:52 +0000
Message-ID: <337052.rc1744691147@nixpkgs.nixlore.dev>
In-Reply-To: <337052.patch.30034ed5a09c@nixpkgs.nixlore.dev>
References: <337052@nixpkgs.nixlore.dev> <337052.patch.30034ed5a09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337052#discussion_r1744691147
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -1,20 +1,19 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "imapsync";
> -    repo = "imapsync";
> -    rev = "imapsync-${version}";
> -    sha256 = "sha256-nlNePOV3Y0atEPSRByRo3dHj/WjIaefEDeWdMKTo4gc=";
> +  src = fetchurl {
> +    url = "https://imapsync.lamiral.info/dist/old_releases/2.290/imapsync-${version}.tgz";
> +    sha256 = "sha256-uFhTxnaUDP793isfpF/7T8d4AnXDL4uN6zU8igY+EFE=";

```suggestion
    hash = "sha256-uFhTxnaUDP793isfpF/7T8d4AnXDL4uN6zU8igY+EFE=";
```
