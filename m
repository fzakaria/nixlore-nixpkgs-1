From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpm-cmake: Set CURRENT_CPM_VERSION; adopt; format
Date: Sun, 10 Nov 2024 13:29:27 +0000
Message-ID: <354654.rc1835696440@nixpkgs.nixlore.dev>
In-Reply-To: <354654.patch.7d627de21ba2@nixpkgs.nixlore.dev>
References: <354654@nixpkgs.nixlore.dev> <354654.patch.7d627de21ba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354654#discussion_r1835696440
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
> @@ -14,6 +15,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-KIRVztkE72juIgXquZlC6AYo78QKHBD7iCvCa+ri66k=";
>    };
>  
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

Otherwise LGTM.
