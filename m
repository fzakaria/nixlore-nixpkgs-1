From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Sun, 04 Aug 2024 14:27:46 +0000
Message-ID: <296424.rc1703229588@nixpkgs.nixlore.dev>
In-Reply-To: <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.patch.e197edf9ed72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1703229588
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    "--skip test_snappy::snappy_decompress_url"
> +    "--skip test_sniff::sniff_justmime_remote"
> +    "--skip test_sniff::sniff_url_notcsv"
> +    "--skip test_sniff::sniff_url_snappy"
> +    "--skip test_sniff::sniff_url_snappy_noinfer"
> +    "--skip test_to::to_parquet_dir"
> +    "--skip test_validate::validate_adur_public_toilets_dataset_with_json_schema_url"
> +  ];

Comments would be helpful on why these tests need to be disabled.
