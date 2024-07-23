From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Tue, 23 Jul 2024 21:44:53 +0000
Message-ID: <329403.rc1688762852@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.e89304a6e803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1688762852
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "test_typeweb_export"
> +    "test_submodule_url"
> +    "test_uncurl_progress_reporting_to_annex"
> +    "test_archivist_retrieval"
> +    "test_archivist_retrieval_legacy"
> +
> +    # hardcoded /bin path
> +    "test_auto_if_wanted_data_transfer_path_restriction"

This test is not in the code🤔
