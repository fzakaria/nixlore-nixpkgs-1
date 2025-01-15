From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-conventional-commits: init at 2.7.2
Date: Wed, 15 Jan 2025 10:54:46 +0000
Message-ID: <373930.rc1916351381@nixpkgs.nixlore.dev>
In-Reply-To: <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
References: <373930@nixpkgs.nixlore.dev> <373930.patch.2206f31a0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373930#discussion_r1916351381
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-conventional-commits/package.nix b/pkgs/by-name/gi/git-conventional-commits/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "2.6.7";
> +in
> +buildNpmPackage {
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "qoomon";
> +    repo = pname;

```suggestion
    repo = "git-conventional-commits";
```
Also remove `pname` usage from `installPhase` and `meta.mainProgram`
