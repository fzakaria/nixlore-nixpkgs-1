From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csv-tui: init at 1.1
Date: Sat, 17 Aug 2024 14:50:36 +0000
Message-ID: <334839.rc1720787725@nixpkgs.nixlore.dev>
In-Reply-To: <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
References: <334839@nixpkgs.nixlore.dev> <334839.patch.f55abc85a92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334839#discussion_r1720787725
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csv-tui/package.nix b/pkgs/by-name/cs/csv-tui/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "csv-tui";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nathangavin";
> +    repo = pname;

```suggestion
    repo = "csv-tui";
```
Avoid `repo = pname;`. See https://github.com/nix-community/nixpkgs-lint/issues/21
