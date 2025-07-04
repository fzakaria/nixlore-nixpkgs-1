From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] local-content-share: init at 31
Date: Fri, 04 Jul 2025 16:16:36 +0000
Message-ID: <421331.rc2185713633@nixpkgs.nixlore.dev>
In-Reply-To: <421331.patch.9ffc4b48305c@nixpkgs.nixlore.dev>
References: <421331@nixpkgs.nixlore.dev> <421331.patch.9ffc4b48305c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421331#discussion_r2185713633
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-content-share/package.nix b/pkgs/by-name/lo/local-content-share/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "local-content-share";
> +  version = "31";
> +
> +  src = fetchFromGitHub {
> +    owner = "Tanq16";
> +    repo = "local-content-share";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-BVO804Ndjbg4uEE1bufZcGZxEVdraV29LJ6yBWXTakA=";

```suggestion
    hash = "sha256-BVO804Ndjbg4uEE1bufZcGZxEVdraV29LJ6yBWXTakA=";
```
