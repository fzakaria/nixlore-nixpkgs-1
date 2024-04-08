From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Mon, 08 Apr 2024 22:16:56 +0000
Message-ID: <302681.rc1556483930@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.30198722d156@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.30198722d156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1556483930
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.md b/nixos/modules/services/network-filesystems/samba.md
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  services.samba = {
> +    enable = true;
> +    openFirewall = true;
> +    settings = {
> +      public = {
> +        path = "/public";
> +        "read only" = true;

```suggestion
        "read only" = "yes";
```
