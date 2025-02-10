From: "harryposner" <harryposner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osc: init at 0.4.7
Date: Mon, 10 Feb 2025 00:41:49 +0000
Message-ID: <380765.rc1948285031@nixpkgs.nixlore.dev>
In-Reply-To: <380765.patch.4f81f4ebebc8@nixpkgs.nixlore.dev>
References: <380765@nixpkgs.nixlore.dev> <380765.patch.4f81f4ebebc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380765#discussion_r1948285031
X-GitHub-Login: harryposner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule {

```suggestion
buildGoModule rec {
```
