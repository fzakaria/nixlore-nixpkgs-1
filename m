From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-branch: init at 0-unstable-2023-12-06
Date: Sat, 07 Jun 2025 22:41:21 +0000
Message-ID: <413186.rc2134191026@nixpkgs.nixlore.dev>
In-Reply-To: <413186.patch.bfac20634dff@nixpkgs.nixlore.dev>
References: <413186@nixpkgs.nixlore.dev> <413186.patch.bfac20634dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413186#discussion_r2134191026
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-branch/package.nix b/pkgs/by-name/gh/gh-branch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mislav";
> +    repo = "gh-branch";
> +    rev = "7ed0aff7601dc4162e0cac8835ecd73409d8a009";
> +    hash = "sha256-yiRSXU/jLi067i+gBb3cEHTOuo+w3oEVsGL0NN6shl8=";
> +  };
> +
> +  propagatedBuildInput = with pkgs; [

There is a typo here
```suggestion
  propagatedBuildInputs = with pkgs; [
```
