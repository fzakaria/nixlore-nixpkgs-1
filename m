From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Wed, 30 Apr 2025 21:28:26 +0000
Message-ID: <382394.rc2069466933@nixpkgs.nixlore.dev>
In-Reply-To: <382394.patch.0011bf7da930@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev> <382394.patch.0011bf7da930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#discussion_r2069466933
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/download-models.patch b/pkgs/by-name/wh/whisper-cpp/download-models.patch
> @@ -15,39 +15,43 @@ index 1f1075b..7476c8e 100755
> [...]
> +@@ -80,8 +70,8 @@ list_models() {
>       printf "\n\n"
>   }
> 
>  -if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
>  -    printf "Usage: %s <model> [models_path]\n" "$0"
> -+if [ "$#" -ne 1 ]; then
> ++if [ "$#" -lt 1 ]; then

just a quick check: is the `-ne` -> `-lt` change intentional?
