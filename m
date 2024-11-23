From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Sat, 23 Nov 2024 12:03:00 +0000
Message-ID: <351508.rc1855181888@nixpkgs.nixlore.dev>
In-Reply-To: <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1855181888
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # Set RIME_DATA_DIR to work around test_get_candidates during checkPhase
> +  env.RIME_DATA_DIR = "${rime-data}/share/rime-data";
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "A language server for Rime input method engine";

```suggestion
    description = "Language server for Rime input method engine";
```
