From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.1 -> 0.4.3
Date: Tue, 25 Feb 2025 18:24:28 +0000
Message-ID: <383529.rc1970320472@nixpkgs.nixlore.dev>
In-Reply-To: <383529.patch.398b55f900e5@nixpkgs.nixlore.dev>
References: <383529@nixpkgs.nixlore.dev> <383529.patch.398b55f900e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383529#discussion_r1970320472
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
> @@ -15,13 +15,13 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "veilid";
> -  version = "0.4.1";
> +  version = "0.4.3";
>  
>    src = fetchFromGitLab {
>      owner = "veilid";
>      repo = pname;

```suggestion
    repo = "veilid";
```
#277994
