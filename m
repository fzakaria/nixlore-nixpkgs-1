From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: install manpage
Date: Thu, 13 Jun 2024 11:59:30 +0000
Message-ID: <319385.rc1638085881@nixpkgs.nixlore.dev>
In-Reply-To: <319385.patch.75e612587b34@nixpkgs.nixlore.dev>
References: <319385@nixpkgs.nixlore.dev> <319385.patch.75e612587b34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319385#discussion_r1638085881
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-offline/package.nix b/pkgs/by-name/ap/apt-offline/package.nix
> @@ -18,6 +19,8 @@ in
>  python3Packages.buildPythonApplication {
>    inherit pname version src;

```suggestion
 
  outputs = [ "out" "man" ];

```
