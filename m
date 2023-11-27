From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Mon, 27 Nov 2023 16:13:53 +0000
Message-ID: <261704.rc1406409339@nixpkgs.nixlore.dev>
In-Reply-To: <261704.r1750818693@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.r1750818693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1406409339
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dublin-traceroute/default.nix b/pkgs/tools/networking/dublin-traceroute/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ jsoncpp libtins libpcap openssl ];
> +
> +  outputs = [
> +    "out"
> +    "lib"
> +    "dev"
> +  ];
> +

```suggestion

  # 0.4.2 was tagged in 2017
  passthru.updateScript = unstableGitUpdater { }; 

```
