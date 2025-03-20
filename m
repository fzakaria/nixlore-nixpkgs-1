From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isrcsubmit: 2.1.0 -> 2.1.0-unstable-2023-08-10
Date: Thu, 20 Mar 2025 03:48:11 +0000
Message-ID: <390246.rc2004764504@nixpkgs.nixlore.dev>
In-Reply-To: <390246.patch.463af127de3d@nixpkgs.nixlore.dev>
References: <390246@nixpkgs.nixlore.dev> <390246.patch.463af127de3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390246#discussion_r2004764504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isrcsubmit/package.nix b/pkgs/by-name/is/isrcsubmit/package.nix
> @@ -2,30 +2,47 @@
> [...]
> +    hash = "sha256-6SJt0wtXC49Eh6g7DBy73MeCueF7CRuCvYC27es1qAM=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [
> -    musicbrainzngs
> -    discid
> -  ];
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
