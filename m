From: "YvesStraten" <YvesStraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 09:39:17 +0000
Message-ID: <312338.rc1604646789@nixpkgs.nixlore.dev>
In-Reply-To: <312338.rc1604612133@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.rc1604612133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1604646789
X-GitHub-Login: YvesStraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "2024-05-17-unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "pijulius";
> +    repo = "picom";
> +    rev = "e7b14886ae644aaa657383f7c4f44be7797fd5f6";
> +    sha256 = "1xi7bk8yicdvpn17cjws9q4xff8dcgl664i6pkdyhfwwg3j6j1b1";
> +    fetchSubmodules = true;

Interesting, I thought that it was needed, as the instructions said so. Removing it
