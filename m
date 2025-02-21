From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomi: 1.3.2 -> 1.5.0
Date: Fri, 21 Feb 2025 15:30:52 +0000
Message-ID: <383627.rc1965686851@nixpkgs.nixlore.dev>
In-Reply-To: <383627.patch.f3f5631ab24d@nixpkgs.nixlore.dev>
References: <383627@nixpkgs.nixlore.dev> <383627.patch.f3f5631ab24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383627#discussion_r1965686851
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
> @@ -6,24 +6,27 @@
> [...]
> +  vendorHash = "sha256-mir3aAYDlBNUX+OhQMG2lKLEpTj8OrisvbyqYHTFiOY=";
>  
>    subPackages = [ "." ];
>  
>    meta = with lib; {
>      description = "Replacement for UNIX rm command";
>      homepage = "https://github.com/b4b4r07/gomi";
>      license = licenses.mit;

```suggestion
  meta = {
    description = "Replacement for UNIX rm command";
    homepage = "https://github.com/b4b4r07/gomi";
    license = lib.licenses.mit;
```
