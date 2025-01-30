From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Thu, 30 Jan 2025 22:43:13 +0000
Message-ID: <354733.rc1936389819@nixpkgs.nixlore.dev>
In-Reply-To: <354733.patch.c922aecbc361@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.patch.c922aecbc361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1936389819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -1,128 +1,138 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xonsh";
> +    repo = "xonsh";
> +    tag = version;
> +    hash = "sha256-20egNKlJjJO1wdy1anApz0ADBnaHPUSqhfrsPe3QQIs=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
