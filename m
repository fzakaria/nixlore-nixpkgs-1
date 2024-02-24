From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-poi: init at 0.9.8
Date: Sat, 24 Feb 2024 14:35:25 +0000
Message-ID: <290766.rc1501564831@nixpkgs.nixlore.dev>
In-Reply-To: <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev> <290766.patch.a9bfb0a872e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766#discussion_r1501564831
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-poi/package.nix b/pkgs/by-name/gh/gh-poi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  vendorHash = "sha256-D/YZLwwGJWCekq9mpfCECzJyJ/xSlg7fC6leJh+e8i0=";
> +
> +  # Skip checks because some of test suites require fixture.
> +  # See: https://github.com/seachicken/gh-poi/blob/v0.9.8/.github/workflows/contract-test.yml#L28-L29
> +  doCheck = false;
> +
> +  passthru.tests = {
> +    version = testers.testVersion { package = gh-poi; };

```
gh-poi> gh-poi --version returned a non-zero exit code.
gh-poi> flag provided but not defined: -version
```
