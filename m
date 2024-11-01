From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepsource: init at 0.8.6
Date: Fri, 01 Nov 2024 10:00:15 +0000
Message-ID: <324286.rc1825654433@nixpkgs.nixlore.dev>
In-Reply-To: <324286.patch.75d4c782597e@nixpkgs.nixlore.dev>
References: <324286@nixpkgs.nixlore.dev> <324286.patch.75d4c782597e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324286#discussion_r1825654433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepsource/package.nix b/pkgs/by-name/de/deepsource/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DeepSourceCorp";
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-6uNb4cQVerrlW/eUkjmlO1i1YKYX3qaVdo0i5cczt+I=";
> +  };
> +
> +  doCheck = false;

Indicate why in a comment on top of or behind this line.
