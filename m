From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Sun, 14 Jul 2024 11:48:53 +0000
Message-ID: <326945.rc1677117918@nixpkgs.nixlore.dev>
In-Reply-To: <326945@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1677117918
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    six
> +    colorama
> +  ];
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with lib; {

Better to avoid `with lib`
