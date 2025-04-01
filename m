From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alive2: 0-unstable-2024-09-23 -> 20.0, Add update script
Date: Tue, 01 Apr 2025 08:07:37 +0000
Message-ID: <393980.rc2022362722@nixpkgs.nixlore.dev>
In-Reply-To: <393980.patch.5732e4b235de@nixpkgs.nixlore.dev>
References: <393980@nixpkgs.nixlore.dev> <393980.patch.5732e4b235de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393980#discussion_r2022362722
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -8,16 +8,17 @@
> [...]
> +  version = "20.0";
>  
>    src = fetchFromGitHub {
>      owner = "AliveToolkit";
>      repo = "alive2";
> -    rev = "05a964284056b38a6dc1f807e7acad64a0308328";
> +    tag = "v${finalAttrs.version}";
>      sha256 = "sha256-okKKUU7WLXLD9Hvsfoz+1HQWoyQ/bqRpBk5ogr7kSJA=";

The hashes also need to be updated when the version is changed:

```suggestion
    hash = "sha256-4QNrBRGH+rxXwb7zTRYAixxipN3ybcXuWCmO+BLU9r4=";
```
