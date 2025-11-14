From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emmy-lua-code-style: init at 1.5.7
Date: Fri, 14 Nov 2025 07:49:22 +0000
Message-ID: <323401.rc2526234519@nixpkgs.nixlore.dev>
In-Reply-To: <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
References: <323401@nixpkgs.nixlore.dev> <323401.patch.6154b41419f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323401#discussion_r2526234519
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emmy-lua-code-style/package.nix b/pkgs/by-name/em/emmy-lua-code-style/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation (self: {
> +  pname = "emmy-lua-code-style";
> +  version = "1.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "CppCXY";
> +    repo = "EmmyLuaCodeStyle";
> +    rev = "refs/tags/${self.version}";

```suggestion
    tag = self.version;
```
This is equivalent but preferred.
