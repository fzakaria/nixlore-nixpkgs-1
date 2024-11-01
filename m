From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_git-sync:_unstable-2022-03-20_=E2=86=92_unstabl?= =?utf-8?q?e-2024-02-15_(#352760)?=
Date: Fri, 01 Nov 2024 10:52:16 +0000
Message-ID: <352779.rc1825694622@nixpkgs.nixlore.dev>
In-Reply-To: <352779.patch.9d9d717c3c35@nixpkgs.nixlore.dev>
References: <352779@nixpkgs.nixlore.dev> <352779.patch.9d9d717c3c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352779#discussion_r1825694622
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-sync/default.nix b/pkgs/applications/version-management/git-sync/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "simonthum";
>      repo = "git-sync";
> -    rev = "8466b77a38b3d5e8b4ed9e3cb1b635e475eeb415";
> -    sha256 = "sha256-8rCwpmHV6wgFCLzPJOKzwN5mG8uD5KIlGFwcgQD+SK4=";
> +    rev = "493b0155fb974b477b6ea623d6e41e13ddad8500";
> +    sha256 = "sha256-hsq+kpB+akjbFKBeHMsP8ibrtygEG2Yf2QW9vFFIano=";

```suggestion
    hash = "sha256-hsq+kpB+akjbFKBeHMsP8ibrtygEG2Yf2QW9vFFIano=";
```
