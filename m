From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jtbl: init at 1.6.0
Date: Sat, 05 Oct 2024 17:38:22 +0000
Message-ID: <346699.rc1788651449@nixpkgs.nixlore.dev>
In-Reply-To: <346699.patch.00abb2f9316e@nixpkgs.nixlore.dev>
References: <346699@nixpkgs.nixlore.dev> <346699.patch.00abb2f9316e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346699#discussion_r1788651449
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtbl/package.nix b/pkgs/by-name/jt/jtbl/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kellyjonbrazil";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-ILQwUpjNueaYR5hxOWd5kZSPhVoFnnS2FcttyKSTPr8=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
