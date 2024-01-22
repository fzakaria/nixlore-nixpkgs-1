From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Mon, 22 Jan 2024 19:19:41 +0000
Message-ID: <282756.rc1462303601@nixpkgs.nixlore.dev>
In-Reply-To: <282756.rc1461301578@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.rc1461301578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1462303601
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-ElPzJDQ1q+i1OyliychSUA9pT6yGSwjn/sKV0JX5wrQ=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = [ wxGTK31 ];
> +

This breaks wx-config autconf detection
