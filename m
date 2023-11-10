From: "jcdickinson" <jcdickinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: init at v1.000
Date: Fri, 10 Nov 2023 04:53:02 +0000
Message-ID: <266552.rc1388899933@nixpkgs.nixlore.dev>
In-Reply-To: <266552.rc1388815750@nixpkgs.nixlore.dev>
References: <266552@nixpkgs.nixlore.dev> <266552.rc1388815750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266552#discussion_r1388899933
X-GitHub-Login: jcdickinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Monaspace";
> +    longDescription = "An innovative superfamily of fonts for code.";
> +    homepage = "https://monaspace.githubnext.com/";
> +    license = licenses.ofl;
> +    platforms = platforms.all;
> +    maintainers = [];

And done, thanks for taking ownership.
