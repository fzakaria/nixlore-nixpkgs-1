From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oksh: 7.5 -> 7.6
Date: Sat, 14 Dec 2024 21:46:44 +0000
Message-ID: <365246.rc1885399163@nixpkgs.nixlore.dev>
In-Reply-To: <365246.patch.66ee521b92e2@nixpkgs.nixlore.dev>
References: <365246@nixpkgs.nixlore.dev> <365246.patch.66ee521b92e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365246#discussion_r1885399163
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oksh/package.nix b/pkgs/by-name/ok/oksh/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "7.6";
>  
>    src = fetchFromGitHub {
>      owner = "ibara";
>      repo = pname;
>      rev = "${pname}-${version}";
> -    sha256 = "sha256-r75jjH1E7/36b0ebjsZK7rAuOHEyaIta5Bi8nB4zVjo=";
> +    sha256 = "sha256-iEV0ibEXwJioBaKN2Tuy0+SaVs8q0Ac4bImP8zhI7oI=";

```suggestion
    hash = "sha256-iEV0ibEXwJioBaKN2Tuy0+SaVs8q0Ac4bImP8zhI7oI=";
```
hash is preferred for sri notation
https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub
