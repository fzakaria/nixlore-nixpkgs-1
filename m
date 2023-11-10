From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] cosmic-edit: unstable-2023-11-02 -> unstable-2023-11-29
Date: Fri, 10 Nov 2023 15:30:14 +0000
Message-ID: <266271.rc1389546917@nixpkgs.nixlore.dev>
In-Reply-To: <266271.r1725028746@nixpkgs.nixlore.dev>
References: <266271@nixpkgs.nixlore.dev> <266271.r1725028746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266271#discussion_r1389546917
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/cosmic-edit/default.nix b/pkgs/applications/editors/cosmic-edit/default.nix
> @@ -24,21 +24,22 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "cosmic-edit";
> -    rev = "ee2dea71e6e21967bc705046f9650407d07cdada";
> -    sha256 = "sha256-27j9Imlyzwy2yjpNsWWcX0qW38ZxMDkht1Eaggr4NYY=";
> +    rev = "c66a28320a5274d62d68a6d90567bcf4d3e9666c";
> +    sha256 = "sha256-QmIF2QAKx/dImKLy2qXJHIBs+/JhbHXE4FTqR2FClrA=";

```suggestion
    hash = "sha256-QmIF2QAKx/dImKLy2qXJHIBs+/JhbHXE4FTqR2FClrA=";
```
The hash string already describes the algorithm
