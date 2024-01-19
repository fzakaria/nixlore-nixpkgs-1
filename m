From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: refactor
Date: Fri, 19 Jan 2024 02:41:28 +0000
Message-ID: <281239.rc1458217145@nixpkgs.nixlore.dev>
In-Reply-To: <281239.patch.8b6bc72049fe@nixpkgs.nixlore.dev>
References: <281239@nixpkgs.nixlore.dev> <281239.patch.8b6bc72049fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281239#discussion_r1458217145
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''

Hope you don't mind some extra suggestions, since it's a refactor and all.

```suggestion
  installPhase = ''
    runHook preInstall
```
