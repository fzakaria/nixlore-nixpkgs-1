From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-netns: init at 2.3.4
Date: Sun, 01 Sep 2024 12:59:33 +0000
Message-ID: <338770.rc1740100366@nixpkgs.nixlore.dev>
In-Reply-To: <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
References: <338770@nixpkgs.nixlore.dev> <338770.patch.052ae3571bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338770#discussion_r1740100366
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-netns/package.nix b/pkgs/by-name/wg/wg-netns/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dadevel";
> +    repo = "wg-netns";
> +    rev = "v${version}";
> +    hash = "sha256-N5MY7EoskrOR3eMrt8Y2GcIJhIvyAjQyhttT/5bWhEg=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
