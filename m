From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multitail: 7.1.3 -> 7.1.5
Date: Tue, 29 Oct 2024 10:23:40 +0000
Message-ID: <350872.rc1820527385@nixpkgs.nixlore.dev>
In-Reply-To: <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
References: <350872@nixpkgs.nixlore.dev> <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350872#discussion_r1820527385
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
> @@ -1,14 +1,14 @@
> [...]
>    pname = "multitail";
>  
>    src = fetchFromGitHub {
>      owner = "folkertvanheusden";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-4iAFxDAS3gthYPECzyFj0AKzIGwZ9hTJ96fCnQGLbXU=";
> +    sha256 = "sha256-c9NlQLgHngNBbADZ6/legWFaKHJAQR/LZIfh8bJoc4Y=";

```suggestion
    hash = "sha256-c9NlQLgHngNBbADZ6/legWFaKHJAQR/LZIfh8bJoc4Y=";
```
