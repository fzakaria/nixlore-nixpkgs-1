From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-statuses: init at 0.3.1
Date: Sun, 06 Jul 2025 09:23:37 +0000
Message-ID: <422885.rc2188128677@nixpkgs.nixlore.dev>
In-Reply-To: <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
References: <422885@nixpkgs.nixlore.dev> <422885.patch.07b4778c42d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422885#discussion_r2188128677
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "git-statuses";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bircni";
> +    repo = "git-statuses";
> +    rev = version;

```suggestion
    tag = "v${finalAttrs.version}";
```
