From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criticality_score: init at version v2.0.2
Date: Thu, 24 Oct 2024 07:24:51 +0000
Message-ID: <271236.rc1814414769@nixpkgs.nixlore.dev>
In-Reply-To: <271236.patch.51892683d215@nixpkgs.nixlore.dev>
References: <271236@nixpkgs.nixlore.dev> <271236.patch.51892683d215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271236#discussion_r1814414769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criticality_score/package.nix b/pkgs/by-name/cr/criticality_score/package.nix
> @@ -0,0 +1,34 @@
> +{ buildGoModule
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildGoModule rec {
> +  pname = "criticality_score";
> +  version = "2.0.2";

```suggestion
  version = "2.0.4";
```
New version released by now
