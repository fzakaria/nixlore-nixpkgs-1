From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: init at 0.2.9
Date: Tue, 25 Feb 2025 18:55:56 +0000
Message-ID: <384860.rc1970360065@nixpkgs.nixlore.dev>
In-Reply-To: <384860.patch.3ef3f3a3bc1a@nixpkgs.nixlore.dev>
References: <384860@nixpkgs.nixlore.dev> <384860.patch.3ef3f3a3bc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384860#discussion_r1970360065
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
> +  dontNpmBuild = true;
> +
> +  AUTHORIZED = "1";

What does this mean?
