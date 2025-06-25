From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: init at 0.25.2
Date: Wed, 25 Jun 2025 09:16:42 +0000
Message-ID: <417031.rc2166236348@nixpkgs.nixlore.dev>
In-Reply-To: <417031.patch.3cc753c6cebe@nixpkgs.nixlore.dev>
References: <417031@nixpkgs.nixlore.dev> <417031.patch.3cc753c6cebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417031#discussion_r2166236348
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    "--skip=commands::transcode::tests::transcode_command_tests::transcode_command"
> +    "--skip=utils::source::tests::source_provider_tests::source_provider"
> +  ];
> +
> +  preCheck = ''
> +    # From samples/download-sample
> +    mkdir samples/content/
> +    ln -s ${finalAttrs.passthru.testSampleContent} "samples/content/Tennyson - With You (2014) [Digital] "'{'"16-44.1 Bandcamp"'}'" (FLAC)"

@Aleksanaa.
