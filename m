From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clink: init at 2024.12.07-unstable-2026-09-11
Date: Tue, 08 Jul 2025 01:32:17 +0000
Message-ID: <423352.rc2191297997@nixpkgs.nixlore.dev>
In-Reply-To: <423352.patch.f29c1d4e2b3d@nixpkgs.nixlore.dev>
References: <423352@nixpkgs.nixlore.dev> <423352.patch.f29c1d4e2b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423352#discussion_r2191297997
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clink/package.nix b/pkgs/by-name/cl/clink/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pname = "clink";
> +  version = "0-unstable-2024-12-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "Smattr";
> +    repo = "clink";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-BfKmipoc/dxa7ZYErV+DNV5sIRCvApZdNcIbHYlCwck=";

update rev (and hash)

latest unstable
```suggestion
    rev = "61b9fe923c90c5d291c6f60f4eda76b87a3d4c04";
    hash = "sha256-BfKmipoc/dxa7ZYErV+DNV5sIRCvApZdNcIbHYlCwck=";
```

latest stable

```suggestion
    rev = "0af5e82f8f118381710acd5a27ad015afd79dc3f";
    hash = "sha256-BfKmipoc/dxa7ZYErV+DNV5sIRCvApZdNcIbHYlCwck=";
```
