From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 12:03:28 +0000
Message-ID: <310955.rc1597623467@nixpkgs.nixlore.dev>
In-Reply-To: <310955.patch.feac6072dc87@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.patch.feac6072dc87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597623467
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/glanceapp/glance";
> +    changelog = "https://github.com/glanceapp/glance/releases/tag/v${version}";
> +    description = "A self-hosted dashboard that puts all your feeds in one place";
> +    mainProgram = "glance";
> +    license = licenses.agpl3Only;
> +    maintainers = [dvn];

Do you mean `lib.maintainers.dvn`? This doesn't look it would work atm
