From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishPlugin.fish-git-abbr: init at 0.2.1-unstable-2023-06-19
Date: Thu, 25 Apr 2024 19:52:02 +0000
Message-ID: <297873.rc1580048817@nixpkgs.nixlore.dev>
In-Reply-To: <297873.patch.a5d9c6fcc275@nixpkgs.nixlore.dev>
References: <297873@nixpkgs.nixlore.dev> <297873.patch.a5d9c6fcc275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297873#discussion_r1580048817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/git-abbr.nix b/pkgs/shells/fish/plugins/git-abbr.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "fish-git-abbr";
> +  version = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
> +
> +  src = fetchFromGitHub {
> +    owner = "lewisacidic";
> +    repo = "fish-git-abbr";
> +    rev = "${version}";

```suggestion
  version = "0.2.1-unstable-2023-06-19";

  src = fetchFromGitHub {
    owner = "lewisacidic";
    repo = "fish-git-abbr";
    rev = "dc590a5b9d9d2095f95f7d90608b48e55bea0b0e";
```
