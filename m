From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.18 -> 1.6.19
Date: Fri, 16 Feb 2024 15:10:33 +0000
Message-ID: <289302.rc1492615743@nixpkgs.nixlore.dev>
In-Reply-To: <289302.patch.e4bbd3136260@nixpkgs.nixlore.dev>
References: <289302@nixpkgs.nixlore.dev> <289302.patch.e4bbd3136260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289302#discussion_r1492615743
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubetail/default.nix b/pkgs/applications/networking/cluster/kubetail/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.6.19";
>  
>    src = fetchFromGitHub {
>      owner = "johanhaleby";
>      repo = "kubetail";
>      rev = version;
> -    sha256 = "sha256-Gde5thEpMX3h0e1eoC8SeDdkZfa02CmQf3ELLMeEWGU=";
> +    sha256 = "sha256-s+rz30VWG4RijeJuRYEhCmgFDjaxJ+4twgXrGkNc5c8=";

```suggestion
    hash = "sha256-s+rz30VWG4RijeJuRYEhCmgFDjaxJ+4twgXrGkNc5c8=";
```
