From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-util: 3.2 -> 3.3
Date: Sat, 04 May 2024 07:47:04 +0000
Message-ID: <308858.rc1589922140@nixpkgs.nixlore.dev>
In-Reply-To: <308858.rc1589853964@nixpkgs.nixlore.dev>
References: <308858@nixpkgs.nixlore.dev> <308858.rc1589853964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308858#discussion_r1589922140
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -100,7 +56,11 @@ buildPythonApplication rec {
>  
>    propagatedBuildInputs = [

I did some testing and since pip only has to be in the path during runtime it should be in `propagatedBuildInputs`.
In its current form it isn't actually used.
