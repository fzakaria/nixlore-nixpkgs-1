From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] New package ankama-launcher
Date: Tue, 20 Aug 2024 09:54:08 +0000
Message-ID: <336028.rc1723037980@nixpkgs.nixlore.dev>
In-Reply-To: <336028.r2247540338@nixpkgs.nixlore.dev>
References: <336028@nixpkgs.nixlore.dev> <336028.r2247540338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336028#discussion_r1723037980
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    curlOptsList = [ "-A" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36" "-L"];
> +  };
> +in
> +
> +appimageTools.wrapType2 {
> +  name = pname;
> +  version = version;
> +  src = src;

```suggestion
  inherit pname version src;
```
