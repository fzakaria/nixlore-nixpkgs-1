From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizincide: 2.5.5 -> 2.7.6
Date: Thu, 16 Nov 2023 11:35:04 +0000
Message-ID: <265073.rc1395563456@nixpkgs.nixlore.dev>
In-Reply-To: <265073.rc1393103365@nixpkgs.nixlore.dev>
References: <265073@nixpkgs.nixlore.dev> <265073.rc1393103365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265073#discussion_r1395563456
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.7.6";
>  
>    src = fetchFromGitHub {
>      owner = "MiniZinc";
>      repo = "MiniZincIDE";
>      rev = version;
> -    sha256 = "sha256-0U3KFRDam8psbCaEOcrwqzICAy1oBgo8SFEiR/PMqZk=";
> +    sha256 = "sha256-NUGQmOkdnEZq+wr/VhjSR/IBwF565U4QlTkmpjOYJes=";

Should be fixed
