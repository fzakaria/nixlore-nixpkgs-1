From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: init at 0.10.3-etke39
Date: Mon, 14 Apr 2025 18:49:14 +0000
Message-ID: <397055.rc2042742733@nixpkgs.nixlore.dev>
In-Reply-To: <397055.rc2042632181@nixpkgs.nixlore.dev>
References: <397055@nixpkgs.nixlore.dev> <397055.rc2042632181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397055#discussion_r2042742733
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synapse-admin-etkecc/package.nix b/pkgs/by-name/sy/synapse-admin-etkecc/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  fetchFromGitHub,
> +  fetchYarnDeps,
> +  yarnConfigHook,
> +  yarnBuildHook,
> +  nodejs,
> +  nix-update-script,
> +  writers,
> +}:

[Applied your suggestion](https://github.com/NixOS/nixpkgs/compare/d857cfb955382d92019385174a42b4b9daae9f87..2e18b386b09c1845b1b8036c0b43508be018cc04), however I don't really like how the new formatter indents the entire `mkDerivation` block. Is there any more elegant way to do this? The only way to throw an error I know of that doesn't require this indentation is the `assert e1; e2` syntax, but this doesn't allow setting a custom error message.
