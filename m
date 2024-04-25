From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 20:04:50 +0000
Message-ID: <304943.rc1580062001@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.6e5179b8bee2@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.6e5179b8bee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1580062001
X-GitHub-Login: SuperSandro2000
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

Can you try to upstream the generic fixes in there?
