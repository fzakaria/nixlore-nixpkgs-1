From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] technititum-dns-server: 13.2 -> 13.2.2
Date: Fri, 13 Dec 2024 15:01:37 +0000
Message-ID: <363529.rc1884066960@nixpkgs.nixlore.dev>
In-Reply-To: <363529.patch.388293b84e55@nixpkgs.nixlore.dev>
References: <363529@nixpkgs.nixlore.dev> <363529.patch.388293b84e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363529#discussion_r1884066960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server-library/package.nix b/pkgs/by-name/te/technitium-dns-server-library/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pname = "technitium-dns-server-library";
> -  version = "dns-server-v13.2";
> +  version = "dns-server-v13.2.2";
>  
>    src = fetchFromGitHub {
>      owner = "TechnitiumSoftware";
>      repo = "TechnitiumLibrary";
>      rev = "refs/tags/${version}";

```suggestion
    tag = "dns-server-v${version}";
```
