From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] it-tools: init at 2024.5.13-a0bc346
Date: Wed, 23 Oct 2024 19:54:49 +0000
Message-ID: <324728.rc1813447473@nixpkgs.nixlore.dev>
In-Reply-To: <324728.patch.8402c5f559dd@nixpkgs.nixlore.dev>
References: <324728@nixpkgs.nixlore.dev> <324728.patch.8402c5f559dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324728#discussion_r1813447473
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    tests = nixosTests.n8n;
> +  };
> +
> +  meta = with lib; {
> +    description = "Collection of handy online tools for developers, with great UX";

Adjective-only description = useless
