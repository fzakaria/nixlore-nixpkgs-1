From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20240805-1 -> 20240816
Date: Sat, 10 Aug 2024 16:32:51 +0000
Message-ID: <333715.rc1712671505@nixpkgs.nixlore.dev>
In-Reply-To: <333715.patch.eaf78e10386a@nixpkgs.nixlore.dev>
References: <333715@nixpkgs.nixlore.dev> <333715.patch.eaf78e10386a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333715#discussion_r1712671505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "signalbackup-tools";
> -  version = "20240805-1";
> +  version = "20240810-1";
>  
>    src = fetchFromGitHub {
>      owner = "bepaald";
>      repo = pname;

```suggestion
    repo = "signalbackup-tools";
```
#277994
