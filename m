From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phase-cli: init at 1.18.6
Date: Sun, 05 Jan 2025 09:41:17 +0000
Message-ID: <370308.rc1903233766@nixpkgs.nixlore.dev>
In-Reply-To: <370308.patch.cd464e4736d8@nixpkgs.nixlore.dev>
References: <370308@nixpkgs.nixlore.dev> <370308.patch.cd464e4736d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370308#discussion_r1903233766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "phasehq";
> +    repo = "cli";
> +    tag = "v${version}";
> +    hash = "sha256-4DvvTIXTV10euFSFpULcomrAhfZbOBZ0MKb5oR9GX64=";
> +  };
> +  build-system = with python3Packages; [

```suggestion
  };

  build-system = with python3Packages; [
```
