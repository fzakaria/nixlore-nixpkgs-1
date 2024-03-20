From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicep: init at 0.26.54
Date: Wed, 20 Mar 2024 13:02:11 +0000
Message-ID: <285440.rc1532041751@nixpkgs.nixlore.dev>
In-Reply-To: <285440.rc1531565039@nixpkgs.nixlore.dev>
References: <285440@nixpkgs.nixlore.dev> <285440.rc1531565039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285440#discussion_r1532041751
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +buildDotnetModule rec {
> +  pname = "bicep";
> +  version = "0.26.54";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = pname;

Sorry, copied an existing dotnet package and forgot to clean it up after getting it to build.
