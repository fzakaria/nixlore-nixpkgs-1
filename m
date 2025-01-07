From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Tue, 07 Jan 2025 09:53:09 +0000
Message-ID: <287593.rc1905191983@nixpkgs.nixlore.dev>
In-Reply-To: <287593.rc1904002468@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.rc1904002468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1905191983
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  ldflags = [
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.tag}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script {

Oh nice, I'll add that in then.
