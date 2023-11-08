From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Wed, 08 Nov 2023 05:48:13 +0000
Message-ID: <265991.rc1386025150@nixpkgs.nixlore.dev>
In-Reply-To: <265991.rc1385541366@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev> <265991.rc1385541366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991#discussion_r1386025150
X-GitHub-Login: MikaelFangel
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

Maybe my explanation was unclear but you append `-unstable-yyyy-my-dd` to you version maybe with a comment why you package unstable and not the stable version. (:
