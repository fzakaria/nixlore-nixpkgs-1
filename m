From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Sat, 18 Jan 2025 21:41:45 +0000
Message-ID: <374726.rc1921221529@nixpkgs.nixlore.dev>
In-Reply-To: <374726.rc1921213442@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev> <374726.rc1921213442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#discussion_r1921221529
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/schismtracker/default.nix b/pkgs/applications/audio/schismtracker/default.nix
> @@ -9,18 +9,21 @@
> [...]
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-J4al7XU+vvehDnp2fRrVesWyUN4i63g5btUkjarpXbk=";
> +    hash = "sha256-CZc5rIAgEydb8JhtkRSqEB9PI7TC58oJZg939GIEiMs=";
>    };
> +  strictDeps = true;

done. thanks!
