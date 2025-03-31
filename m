From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: Migrate to by-name.
Date: Mon, 31 Mar 2025 16:41:41 +0000
Message-ID: <394942.rc2021382732@nixpkgs.nixlore.dev>
In-Reply-To: <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
References: <394942@nixpkgs.nixlore.dev> <394942.patch.1ebd0f5a5c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394942#discussion_r2021382732
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
> @@ -0,0 +1,72 @@
> +{
> +  stdenv,
> +  darwin ? { },

```suggestion
  darwin,
```
