From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 29
Date: Thu, 13 Jun 2024 18:36:13 +0000
Message-ID: <318847.rc1638719439@nixpkgs.nixlore.dev>
In-Reply-To: <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
References: <318847@nixpkgs.nixlore.dev> <318847.patch.fc2c161fe68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318847#discussion_r1638719439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  git,
> +}:
> +buildGoModule rec {
> +  name = "codecrafters-cli";
> +  version = "29";

```suggestion
  version = "29";

```
