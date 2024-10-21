From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Mon, 21 Oct 2024 14:54:54 +0000
Message-ID: <349436.rc1808986349@nixpkgs.nixlore.dev>
In-Reply-To: <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.patch.202cc3dad73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1808986349
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -28,9 +28,9 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> -    maintainers = [ maintainers.khumba ];
> +    maintainers = with maintainers; [ khumba ahoneybun ];

```suggestion
    maintainers = with lib.maintainers; [ khumba ahoneybun ];
```
See #208242 #293767
