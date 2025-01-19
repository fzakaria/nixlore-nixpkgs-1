From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unionfs-fuse: 2.2 -> 3.6
Date: Sun, 19 Jan 2025 15:28:50 +0000
Message-ID: <371691.rc1921579166@nixpkgs.nixlore.dev>
In-Reply-To: <371691.patch.f835a25c46a5@nixpkgs.nixlore.dev>
References: <371691@nixpkgs.nixlore.dev> <371691.patch.f835a25c46a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371691#discussion_r1921579166
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unionfs-fuse/package.nix b/pkgs/by-name/un/unionfs-fuse/package.nix
> @@ -1,20 +1,22 @@
> [...]
>    pname = "unionfs-fuse";
> -  version = "2.2";
> +  version = "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "rpodgorny";
>      repo = "unionfs-fuse";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
