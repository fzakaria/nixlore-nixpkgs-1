From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_22: init at 1.22rc1
Date: Mon, 01 Jan 2024 22:04:19 +0000
Message-ID: <276566.rc1439090396@nixpkgs.nixlore.dev>
In-Reply-To: <276566.patch.f7cd693e669f@nixpkgs.nixlore.dev>
References: <276566@nixpkgs.nixlore.dev> <276566.patch.f7cd693e669f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276566#discussion_r1439090396
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
> @@ -0,0 +1,188 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://go.dev/doc/devel/release#go${lib.versions.majorMinor finalAttrs.version}";
> +    description = "The Go Programming language";
> +    homepage = "https://go.dev/";
> +    license = licenses.bsd3;
> +    maintainers = teams.golang.members;
> +    platforms = platforms.darwin ++ platforms.linux;

retrofit https://github.com/NixOS/nixpkgs/pull/277990 here
