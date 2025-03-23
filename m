From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-meta-json-schema: init at 7.0.3
Date: Sun, 23 Mar 2025 22:26:25 +0000
Message-ID: <389197.rc2009274261@nixpkgs.nixlore.dev>
In-Reply-To: <389197.patch.b15d72589b67@nixpkgs.nixlore.dev>
References: <389197@nixpkgs.nixlore.dev> <389197.patch.b15d72589b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389197#discussion_r2009274261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/source-meta-json-schema/package.nix b/pkgs/by-name/so/source-meta-json-schema/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sourcemeta";
> +    repo = "jsonschema";
> +    rev = "v${version}";
> +    hash = "sha256-x/bRLeH76zqcHxYodVrJYtb8CO35D3ZWYxHvvZ3Jg9A=";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
