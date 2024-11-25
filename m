From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Mon, 25 Nov 2024 01:01:31 +0000
Message-ID: <356878.rc1855652467@nixpkgs.nixlore.dev>
In-Reply-To: <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev> <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#discussion_r1855652467
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
> @@ -32,7 +36,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    nativeBuildInputs = with python3.pkgs; [

`with python3.pkgs;` is not needed, both `copyDesktopItems` and `kdePackages` are already defined
