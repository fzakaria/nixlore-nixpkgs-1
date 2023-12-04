From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetexpander: init at 1.0.1
Date: Mon, 04 Dec 2023 08:25:29 +0000
Message-ID: <269750.rc1413519408@nixpkgs.nixlore.dev>
In-Reply-To: <269750.rc1413184608@nixpkgs.nixlore.dev>
References: <269750@nixpkgs.nixlore.dev> <269750.rc1413184608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269750#discussion_r1413519408
X-GitHub-Login: ianmjones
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

How would we do that?

Would I create an extra file in snippetexpanderd's directory with just the `src` expression and then require it in each of packages?

Would I have to move the `version` too?
