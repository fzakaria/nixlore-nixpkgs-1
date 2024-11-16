From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.71.0 -> 2.71.4
Date: Sat, 16 Nov 2024 13:09:22 +0000
Message-ID: <355952.rc1844974701@nixpkgs.nixlore.dev>
In-Reply-To: <355952.patch.ab95b3badffa@nixpkgs.nixlore.dev>
References: <355952@nixpkgs.nixlore.dev> <355952.patch.ab95b3badffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355952#discussion_r1844974701
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfrog-cli/package.nix b/pkgs/by-name/jf/jfrog-cli/package.nix
> @@ -7,17 +7,17 @@
>  
>  buildGo123Module rec {

```suggestion
buildGoModule rec {
```
buildGoModule = buildGo123Module now.
