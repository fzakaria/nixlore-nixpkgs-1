From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqruff: 0.40.0 -> 0.44.0
Date: Fri, 11 Dec 2026 22:16:58 +0000
Message-ID: <599639.rc4894644751@nixpkgs.nixlore.dev>
In-Reply-To: <599639.patch.e499f2ba9767@nixpkgs.nixlore.dev>
References: <599639@nixpkgs.nixlore.dev> <599639.patch.e499f2ba9767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599639#discussion_r4894644751
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211221658.XvgbjLsKDSG-tkQd7-uoYLYEWhNFlxzt4xNm0ivDJcw@z>

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -2,46 +2,26 @@
> [...]
> -      crates/cli/tests/ui_json.rs \
> -      crates/cli/tests/ui.rs \
> -      --replace-fail \
> -      '"../../target/{}/sqruff"' \
> -      '"../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/{}/sqruff"'
> -  '';
> -
>    nativeCheckInputs = [ versionCheckHook ];

nativeInstallCheckInputs
