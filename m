From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tochd: init at 0.13-unstable-2024-06-08
Date: Thu, 31 Jul 2025 05:30:08 +0000
Message-ID: <415377.rc2244387060@nixpkgs.nixlore.dev>
In-Reply-To: <415377.patch.080d120fd99c@nixpkgs.nixlore.dev>
References: <415377@nixpkgs.nixlore.dev> <415377.patch.080d120fd99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415377#discussion_r2244387060
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tochd/package.nix b/pkgs/by-name/to/tochd/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  python3,
> +  mame-tools,
> +  p7zip,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "tochd";
> +  version = "0-unstable-2024-06-08";

```suggestion
  version = "0.13-unstable-2024-06-08";
```
