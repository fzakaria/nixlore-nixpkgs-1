From: "brianmcgee" <brianmcgee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-facter: 0.4.0 -> 0.4.1
Date: Tue, 15 Jul 2025 19:53:10 +0000
Message-ID: <425526.rc2208524653@nixpkgs.nixlore.dev>
In-Reply-To: <425526.rc2208478076@nixpkgs.nixlore.dev>
References: <425526@nixpkgs.nixlore.dev> <425526.rc2208478076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425526#discussion_r2208524653
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-facter/package.nix b/pkgs/by-name/ni/nixos-facter/package.nix
> @@ -23,13 +23,13 @@ let
> [...]
>    pname = "nixos-facter";
> -  version = "0.4.0";
> +  version = "0.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "numtide";
>      repo = "nixos-facter";
>      rev = "v${version}";

Thanks for catching this :pray:
