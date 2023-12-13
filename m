From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-actions-runner: 3.0.1 -> 3.1.0
Date: Wed, 13 Dec 2023 23:34:23 +0000
Message-ID: <266500.rc1425992672@nixpkgs.nixlore.dev>
In-Reply-To: <266500.patch.80189d9062c0@nixpkgs.nixlore.dev>
References: <266500@nixpkgs.nixlore.dev> <266500.patch.80189d9062c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266500#discussion_r1425992672
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
> @@ -7,17 +7,17 @@
>  
>  buildGoModule rec {
>    pname = "forgejo-actions-runner";
> -  version = "3.0.1";
> +  version = "3.1.0";
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";

The upstream repo is now https://code.forgejo.org/forgejo/runner (keeping the read-only mirror would be fine for me though).
