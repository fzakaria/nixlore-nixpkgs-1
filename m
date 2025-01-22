From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 22 Jan 2025 17:24:29 +0000
Message-ID: <294622.rc1925700411@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1923866270@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1923866270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1925700411
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "XEphem";
> +    repo = "XEphem";
> +    rev = version;
> +    hash = "sha256-TuzXrWoJOAHg31DrJObPcHBXgtqR/KWKFRsqddPzL4c=";
> +  };
> +
> +  sourceRoot = "${src.name}/GUI/xephem";

Do you know where the source code for `sourceRoot` is? I tried searching for it in NixOS/nix but couldn't find the definition. I think the error might be that `sourceRoot` changes the mode bits of the parents directories.
