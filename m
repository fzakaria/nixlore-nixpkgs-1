From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 07 Nov 2023 21:52:01 +0000
Message-ID: <265991.rc1385629644@nixpkgs.nixlore.dev>
In-Reply-To: <265991.rc1385541366@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.rc1385541366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1385629644
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mmj2/default.nix b/pkgs/applications/editors/mmj2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "mmj2";
> +  version = "2.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "digama0";
> +    repo = "mmj2";
> +    fetchSubmodules = true;
> +    rev = "1cd95c1fe4435899c8575644fccb412dd77d79e4";

Thanks for the review! How would I try to add the package as unstable? The latest release is from 2017 and uses a different build process and doesn't have the wrapper script.
