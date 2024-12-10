From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.hierarchy-builder: 1.7.0 -> 1.7.1
Date: Tue, 10 Dec 2024 10:11:21 +0000
Message-ID: <362647.rc1877783758@nixpkgs.nixlore.dev>
In-Reply-To: <362647.patch.da384814acb0@nixpkgs.nixlore.dev>
References: <362647@nixpkgs.nixlore.dev> <362647.patch.da384814acb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362647#discussion_r1877783758
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -5,15 +5,15 @@ let hb = mkCoqDerivation {
> [...]
>      { case = range "8.15" "8.18"; out = "1.5.0"; }
>      { case = range "8.15" "8.17"; out = "1.4.0"; }
>      { case = range "8.13" "8.14"; out = "1.2.0"; }
>      { case = range "8.12" "8.13"; out = "1.1.0"; }
>      { case = isEq "8.11";         out = "0.10.0"; }
>    ] null;
> -  release."1.7.0".sha256  = "sha256-WqSeuJhmqicJgXw/xGjGvbRzfyOK7rmkVRb6tPDTAZg=";
> +  release."1.7.1".sha256  = "sha256-MCmOzMh/SBTFAoPbbIQ7aqd3hMcSMpAKpiZI7dbRaGs=";

```suggestion
  release."1.7.1".sha256  = "sha256-MCmOzMh/SBTFAoPbbIQ7aqd3hMcSMpAKpiZI7dbRaGs=";
  release."1.7.0".sha256  = "sha256-WqSeuJhmqicJgXw/xGjGvbRzfyOK7rmkVRb6tPDTAZg=";
```
