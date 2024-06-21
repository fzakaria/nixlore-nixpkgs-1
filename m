From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deface: 1.4.0 -> 1.5.0
Date: Fri, 21 Jun 2024 18:22:35 +0000
Message-ID: <321489.rc1649299477@nixpkgs.nixlore.dev>
In-Reply-To: <321489.patch.75a79cb882f6@nixpkgs.nixlore.dev>
References: <321489@nixpkgs.nixlore.dev> <321489.patch.75a79cb882f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321489#discussion_r1649299477
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/deface/default.nix b/pkgs/applications/video/deface/default.nix
> @@ -39,16 +41,20 @@ python3.pkgs.buildPythonApplication rec {
>    ];
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
We should not override the patch phase.
