From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Sun, 04 Aug 2024 23:13:41 +0000
Message-ID: <296424.rc1703413321@nixpkgs.nixlore.dev>
In-Reply-To: <296424.rc1703229588@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.rc1703229588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1703413321
X-GitHub-Login: detroyejr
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

Fetch and geocode tests require network access. I'd expect the same for tests with "url" in the name. I can take a look at some of the others and see if there's a need for an explanation beyond that.
