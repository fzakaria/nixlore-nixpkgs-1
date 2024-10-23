From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] it-tools: init at 2024.5.13-a0bc346
Date: Wed, 23 Oct 2024 19:51:42 +0000
Message-ID: <324728.rc1813444123@nixpkgs.nixlore.dev>
In-Reply-To: <324728.patch.8402c5f559dd@nixpkgs.nixlore.dev>
References: <324728@nixpkgs.nixlore.dev> <324728.patch.8402c5f559dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324728#discussion_r1813444123
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    cp -r dist $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    tests = nixosTests.n8n;

How does this test the package?
