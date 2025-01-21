From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Tue, 21 Jan 2025 11:43:51 +0000
Message-ID: <294622.rc1923572366@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1923572366
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    owner = "XEphem";
> +    repo = "XEphem";
> +    rev = version;
> +    hash = "sha256-TuzXrWoJOAHg31DrJObPcHBXgtqR/KWKFRsqddPzL4c=";
> +  };
> +
> +  postPatch = ''
> +    cd GUI/xephem

```suggestion
  sourceRoot = "${src.name}/GUI/xephem";

  postPatch = ''
```
