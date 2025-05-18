From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: init at 3.3
Date: Sun, 18 May 2025 00:39:19 +0000
Message-ID: <408147.rc2094282260@nixpkgs.nixlore.dev>
In-Reply-To: <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
References: <408147@nixpkgs.nixlore.dev> <408147.patch.0625ffaf9dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408147#discussion_r2094282260
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "karlyriceditor";
> +  version = "3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "gyunaev";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-i4uZtHxnreow7a5ZX6WCXMUSwgkUJS/1oDCJOgfFjHw=";

```suggestion
    hash = "sha256-i4uZtHxnreow7a5ZX6WCXMUSwgkUJS/1oDCJOgfFjHw=";
```
