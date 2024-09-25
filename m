From: "Sh0g0-1758" <Sh0g0-1758@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: init at 0-unstable-2024-09-23
Date: Wed, 25 Sep 2024 20:07:08 +0000
Message-ID: <344234.rc1775931798@nixpkgs.nixlore.dev>
In-Reply-To: <344234.rc1775910215@nixpkgs.nixlore.dev>
References: <344234@nixpkgs.nixlore.dev> <344234.rc1775910215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344234#discussion_r1775931798
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --add-flags serve                            \
> +      --chdir $out/deps/dokieli
> +  '';
> +
> +  doDist = false;
> +
> +  meta = {
> +    description = "💡 dokieli is a clientside editor for decentralised article publishing, annotations and social interactions";

ok
