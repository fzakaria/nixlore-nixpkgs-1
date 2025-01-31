From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue: 0.11.2 -> 0.12.0
Date: Fri, 31 Jan 2025 23:13:40 +0000
Message-ID: <378363.rc1938078248@nixpkgs.nixlore.dev>
In-Reply-To: <378363.patch.bae3d399e4ea@nixpkgs.nixlore.dev>
References: <378363@nixpkgs.nixlore.dev> <378363.patch.bae3d399e4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378363#discussion_r1938078248
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
> @@ -11,16 +11,16 @@
> [...]
>    pname = "cue";
> -  version = "0.11.2";
> +  version = "0.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "cue-lang";
>      repo = "cue";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
