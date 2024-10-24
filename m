From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-cli: init at 0.14.0
Date: Thu, 24 Oct 2024 06:12:24 +0000
Message-ID: <296655.rc1814324841@nixpkgs.nixlore.dev>
In-Reply-To: <296655.patch.629e5f2ab9ea@nixpkgs.nixlore.dev>
References: <296655@nixpkgs.nixlore.dev> <296655.patch.629e5f2ab9ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296655#discussion_r1814324841
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/tantivy-cli/default.nix b/pkgs/applications/search/tantivy-cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, fetchFromGitHub
> +, rustPlatform
> +, testers
> +, tantivy-cli
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tantivy-cli";
> +  version = "0.14.0";

```suggestion
  version = "0.22.1";
```
