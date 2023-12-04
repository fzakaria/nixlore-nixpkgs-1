From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Mon, 04 Dec 2023 21:58:00 +0000
Message-ID: <269750.rc1414556872@nixpkgs.nixlore.dev>
In-Reply-To: <269750.rc1413184608@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev> <269750.rc1413184608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#discussion_r1414556872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snippetexpanderd/package.nix b/pkgs/by-name/sn/snippetexpanderd/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.0.1";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~ianmjones";
> +    repo = "snippetexpander";
> +    rev = "v${version}";
> +    hash = "sha256-y3TJ+L3kXYfZFzAD1vmhvP6Yarctu5LHq/74005h8sI=";
> +  };

I think the easiest is to just inherit version and src from the main package.
