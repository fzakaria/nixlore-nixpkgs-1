From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 19:45:54 +0000
Message-ID: <387029.rc1980129127@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1980129127
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
> @@ -1,45 +1,65 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "desbma";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "0b2grf98qnikayn18xll01dkm5pjpcjxdffgx1nyw9s0gqig8dg0";
> +    repo = "hddfancontrol";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
