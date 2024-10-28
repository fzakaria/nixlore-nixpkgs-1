From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Mon, 28 Oct 2024 17:29:38 +0000
Message-ID: <319403.rc1819470590@nixpkgs.nixlore.dev>
In-Reply-To: <319403.rc1819264174@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.rc1819264174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1819470590
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +        mv $dir ''${dir#*"_"}
> +    done
> +    popd
> +  '';
> +
> +  makeWrapperArgs = [ ''--add-flags "--voicelib_dir=${voicevox-core}/lib"'' ];
> +
> +  preCheck = ''

Added more comments to the derivations, not just here.
