From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedup-darwin: init at 0.0.6
Date: Fri, 28 Feb 2025 21:32:29 +0000
Message-ID: <385897.rc1976031746@nixpkgs.nixlore.dev>
In-Reply-To: <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
References: <385897@nixpkgs.nixlore.dev> <385897.patch.a09de6a90256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385897#discussion_r1976031746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedup-darwin/package.nix b/pkgs/by-name/de/dedup-darwin/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  pname = "dedup-darwin";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "ttkb-oss";
> +    repo = "dedup";
> +    rev = "release-${finalAttrs.version}";

```suggestion
    tag = "release-${finalAttrs.version}";
```
