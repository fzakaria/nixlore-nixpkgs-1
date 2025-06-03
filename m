From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Tue, 03 Jun 2025 15:42:25 +0000
Message-ID: <413480.rc2124285870@nixpkgs.nixlore.dev>
In-Reply-To: <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev> <413480.patch.78c34e97c661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#discussion_r2124285870
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildGoModule rec {
> +  pname = "boring";
> +  version = "0.11.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "alebeck";
> +    repo = "boring";
> +    rev = version;

```suggestion
    tag = version;
```

suggestion: Preferring tag makes robust src.
