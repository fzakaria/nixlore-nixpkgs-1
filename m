From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 06:57:24 +0000
Message-ID: <284453.rc1804214307@nixpkgs.nixlore.dev>
In-Reply-To: <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.patch.1b212b8a10a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804214307
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deshaw";
> +    repo = "pyflyby";
> +    rev = version;
> +    hash = "sha256-QkoFr9tFtZ+ZEWlxe9csrzoYFl9/V2l4hKYfUWsXUdc=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [

```suggestion
  build-system = with python3.pkgs; [
```
Not sure if `wheel` would come into this, but feel free to look around
