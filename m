From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uchmviewer: init at 8.4
Date: Fri, 17 Jan 2025 17:09:36 +0000
Message-ID: <372943.rc1920496031@nixpkgs.nixlore.dev>
In-Reply-To: <372943.patch.565893559c26@nixpkgs.nixlore.dev>
References: <372943@nixpkgs.nixlore.dev> <372943.patch.565893559c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372943#discussion_r1920496031
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uc/uchmviewer/package.nix b/pkgs/by-name/uc/uchmviewer/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pname = "uchmviewer";
> +  version = "8.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "eBookProjects";
> +    repo = "uChmViewer";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    sha256 = "sha256-p3KIIg2B+sSlwJr1rNMP7JByxYXyYFsj+UyUiDbJge8=";

```suggestion
    hash = "sha256-p3KIIg2B+sSlwJr1rNMP7JByxYXyYFsj+UyUiDbJge8=";
```
