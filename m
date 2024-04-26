From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Fri, 26 Apr 2024 03:32:24 +0000
Message-ID: <304943.rc1580440207@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1580062001@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1580062001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580440207
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    owner = "RimSort";
> +    repo = "RimSort";
> +    rev = "794a20f99a499edbd98a0c15ea425ad86c72ca1b";
> +    hash = "sha256-5ldheNcItNfXRysAGoCi8djLfCfmwLDfW8a3mFjzUQs=";
> +  };
> +
> +  patches = [
> +    ./make-nix-compatible.patch

@SuperSandro2000 this was my big question, don't know what fixes would be accepted or on what timeline etc.

i can try, i dont mind this pr sitting here people can still use it anyways, i just wasn't sure if it'd be preferable to get it working with ugly patches, get it merged, eventually get stuff upstreamed, then remove patches when the package gets updated, or to try to upstream 1st before ever merging

in either case i am going to try to upstream what i can
