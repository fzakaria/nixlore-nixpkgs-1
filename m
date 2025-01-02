From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Thu, 02 Jan 2025 22:36:46 +0000
Message-ID: <367972.rc1901320780@nixpkgs.nixlore.dev>
In-Reply-To: <367972.patch.28d233678536@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.patch.28d233678536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901320780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    finalAttrs: prevAttrs: {
> +      pname = "amnezia-tun2socks";
> +      version = "2.5.4";
> +
> +      src = fetchFromGitHub {
> +        owner = "amnezia-vpn";
> +        repo = "amnezia-tun2socks";
> +        rev = "v${finalAttrs.version}";

```suggestion
        tag = "v${finalAttrs.version}";
```
