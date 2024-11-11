From: "mathstlouis" <mathstlouis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testkube: init at 2.1.56
Date: Mon, 11 Nov 2024 01:31:40 +0000
Message-ID: <353751.rc1835857839@nixpkgs.nixlore.dev>
In-Reply-To: <353751.rc1835564192@nixpkgs.nixlore.dev>
References: <353751@nixpkgs.nixlore.dev> <353751.rc1835564192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353751#discussion_r1835857839
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-X main.version=${version}"
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=v${version}"
> +    "-X main.date=1970-01-01-00:00:01"
> +  ];
> +
> +  doCheck = false;

Fixed in feb8a2753c1f2c9fd5a35edc9b4fd26c293ac1e4. Don't remember why I skipped checks in my personal configs. Build works with check phase now.
