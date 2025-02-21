From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomi: 1.3.2 -> 1.5.0
Date: Fri, 21 Feb 2025 15:29:32 +0000
Message-ID: <383627.rc1965684902@nixpkgs.nixlore.dev>
In-Reply-To: <383627.patch.f3f5631ab24d@nixpkgs.nixlore.dev>
References: <383627@nixpkgs.nixlore.dev> <383627.patch.f3f5631ab24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383627#discussion_r1965684902
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
> @@ -6,24 +6,27 @@
> [...]
>    pname = "gomi";
> -  version = "1.3.2";
> +  version = "1.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "b4b4r07";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    repo = "gomi";
    tag = "v${version}";
```
