From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Fri, 19 Apr 2024 23:30:27 +0000
Message-ID: <305008.rc1573052449@nixpkgs.nixlore.dev>
In-Reply-To: <305008.rc1572677747@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.rc1572677747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1573052449
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "0-unstable-2024-04-19";
> +
> +  src = fetchFromGitHub {
> +    owner = "edfloreshz";
> +    repo = "cosmic-tasks";
> +    rev = "e6d8539991e5e4ce3d01008442bac0aaa7445201";
> +    hash = "sha256-iio0vjZBbUKJm6pC1iETZwQLloZYjnsiNqVWT9woJ/c=";
> +    leaveDotGit = true;

That sounds sus, shouldn't have to. Looks like you can set `VERGEN_GIT_COMMIT_DATE` and `VERGEN_GIT_SHA` to mitigate this. Should be obvious as to what these two envs should be set to.
